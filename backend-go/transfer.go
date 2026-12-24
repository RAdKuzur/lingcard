package main

import (
	"gorm.io/gorm"
	"lingcard-go/helpers/database"
	"lingcard-go/transfers"
	"log"
	"time"
)

func main() {
	db := database.New()
	gormDB := db.Connect()
	defer db.Close()
	log.Printf("Зарегистрировано трансферов: %d", len(transfers.All))
	for _, tr := range transfers.All {
		exists, err := transferExists(gormDB, tr.Name)
		if err != nil {
			log.Fatalf("Ошибка проверки %s: %v", tr.Name, err)
		}
		if exists {
			log.Printf("Трансфер %s уже применён, пропускаю", tr.Name)
			continue
		}

		if !tr.ToTransfer {
			log.Printf("Трансфер %s отключён (ToTransfer=false), пропускаю", tr.Name)
			continue
		}

		log.Printf("Applying: %s", tr.Name)
		if err := tr.Up(gormDB); err != nil {
			log.Printf("Applying: %s failed. %v", tr.Name, err)
			continue
		}

		if err := recordTransfer(gormDB, tr.Name); err != nil {
			log.Printf("Не удалось записать трансфер %s: %v", tr.Name, err)
			continue
		}
		log.Printf("Transfer %s applied.", tr.Name)
	}
}

func transferExists(db *gorm.DB, name string) (bool, error) {
	var count int64
	err := db.Raw("SELECT COUNT(*) FROM transfers WHERE name = ?", name).Scan(&count).Error
	if err != nil {
		return false, err
	}
	return count > 0, nil
}

func recordTransfer(db *gorm.DB, name string) error {
	return db.Exec(
		`INSERT INTO transfers (name, "time", created_at, updated_at) VALUES (?, ?, ?, ?)`,
		name, time.Now(), time.Now(), time.Now(),
	).Error
}
