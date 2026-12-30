package main

import (
	"fmt"
	"lingcard-go/helpers/database"
	"log"
	"os"
	"path/filepath"
	"regexp"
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

	for _, entry := range entries {
		if entry.IsDir() || filepath.Ext(entry.Name()) != ".sql" {
			continue
		}

		name := entry.Name()
		path := filepath.Join("migrations", name)

		var m migration
		if entry.Name() != "init.sql" {
			err := dbConnect.Raw("SELECT * FROM public.migrations WHERE migration = ?", name).Scan(&m).Error
			if err != nil {
				log.Fatalf("Ошибка проверки миграции %s: %v", name, err)
			}

			// Миграция уже применена
			if m.ID != 0 {
				log.Printf("Пропуск (уже применена): %s", name)
				continue
			}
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

		if err := dbConnect.Exec("INSERT INTO public.migrations (migration, batch) VALUES (?, 1)", name).Error; err != nil {
			log.Fatalf("Не удалось записать миграцию %s в журнал: %v", name, err)
		}
		fmt.Printf("Миграция применена: %s\n", name)
	}
}
