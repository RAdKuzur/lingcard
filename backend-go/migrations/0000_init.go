package main

import (
	"lingcard-go/helpers/database"
	"log"
	"os"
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

func main() {
	db := database.New()
	dbConnect := db.Connect()
	defer db.Close()

	content, err := os.ReadFile("migrations/sql/init.sql")
	if err != nil {
		log.Fatalf("Не удалось прочитать файл: %v", err)
	}

	statements := splitSQL(string(content))
	log.Printf("Найдено операторов: %d", len(statements))

	for i, stmt := range statements {
		log.Printf("[%d] Выполняю: %.80s...", i, stmt)
		if err := dbConnect.Exec(stmt).Error; err != nil {
			log.Fatalf("Ошибка SQL [%d]: %v\nЗапрос: %s", i, err, stmt)
		}
	}

	log.Println("init.sql выполнен успешно")
}
