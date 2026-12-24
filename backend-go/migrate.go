package main

import (
	"fmt"
	"lingcard-go/helpers/database"
	"log"
	"os"
	"os/exec"
	"path/filepath"
)

var flag struct {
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
		if entry.IsDir() || filepath.Ext(entry.Name()) != ".go" {
			continue
		}

		path := filepath.Join("migrations", entry.Name())
		err := dbConnect.Raw("SELECT * FROM migrations WHERE migration = ?", entry.Name()).Scan(&flag).Error
		if err != nil {
			fmt.Println("Запуск:", entry.Name())
			cmd := exec.Command("go", "run", path)
			cmd.Stdout = os.Stdout
			cmd.Stderr = os.Stderr
			if err := cmd.Run(); err != nil {
				log.Fatalf("Ошибка выполнения %s: %v", entry.Name(), err)
			}
			err := dbConnect.Exec("INSERT INTO migrations (migration, batch) values (?, 1)", entry.Name()).Error
			if err != nil {
				log.Fatal(err)
			}
		} else if flag.ID != 0 {
			continue
		}
	}
}
