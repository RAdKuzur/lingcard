package main

import (
	"fmt"
	"lingcard-go/helpers/database"
	"log"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strings"
)

var lineCommentRe = regexp.MustCompile(`(?m)--.*$`)

func splitSQL(sql string) []string {
	sql = lineCommentRe.ReplaceAllString(sql, "")
	parts := strings.Split(sql, ";")
	var result []string
	for _, p := range parts {
		p = strings.TrimSpace(p)
		if p != "" {
			result = append(result, p)
		}
	}
	return result
}

type migration struct {
	ID        int
	Migration string
	Batch     int
}

func main() {
	db := database.New()
	dbConnect := db.Connect()
	defer db.Close()

	entries, err := os.ReadDir("migrations")
	if err != nil {
		log.Fatal(err)
	}

	sort.Slice(entries, func(i, j int) bool {
		return entries[i].Name() < entries[j].Name()
	})

	for _, entry := range entries {
		if entry.IsDir() || filepath.Ext(entry.Name()) != ".sql" {
			continue
		}

		name := entry.Name()
		path := filepath.Join("migrations", name)

		alreadyApplied := false
		if name != "init.sql" {
			var m migration
			err := dbConnect.Raw(
				"SELECT * FROM public.migrations WHERE migration = ?", name,
			).Scan(&m).Error
			if err != nil {
				log.Fatalf("Ошибка проверки миграции %s: %v", name, err)
			}
			alreadyApplied = m.ID != 0
		} else {
			var exists bool
			err := dbConnect.Raw(
				"SELECT EXISTS (SELECT 1 FROM information_schema.tables " +
					"WHERE table_schema = 'public' AND table_name = 'migrations')",
			).Scan(&exists).Error
			if err != nil {
				log.Fatalf("Ошибка проверки таблицы migrations: %v", err)
			}
			if exists {
				var m migration
				err := dbConnect.Raw(
					"SELECT * FROM public.migrations WHERE migration = ?", name,
				).Scan(&m).Error
				if err != nil {
					log.Fatalf("Ошибка проверки миграции %s: %v", name, err)
				}
				alreadyApplied = m.ID != 0
			}
		}

		if alreadyApplied {
			log.Printf("Пропуск (уже применена): %s", name)
			continue
		}

		content, err := os.ReadFile(path)
		if err != nil {
			log.Fatalf("Не удалось прочитать файл %s: %v", name, err)
		}

		statements := splitSQL(string(content))
		log.Printf("Запуск миграции %s (операторов: %d)", name, len(statements))

		for i, stmt := range statements {
			log.Printf("[%s][%d] Выполняю: %.80s...", name, i, stmt)
			if err := dbConnect.Exec(stmt).Error; err != nil {
				log.Fatalf("Ошибка SQL [%s][%d]: %v\nЗапрос: %s", name, i, err, stmt)
			}
		}

		if err := dbConnect.Exec(
			"INSERT INTO public.migrations (migration, batch) VALUES (?, 1)", name,
		).Error; err != nil {
			log.Fatalf("Не удалось записать миграцию %s в журнал: %v", name, err)
		}
		fmt.Printf("Миграция применена: %s\n", name)
	}
}
