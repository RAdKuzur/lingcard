package logRepository

import (
	"gorm.io/gorm"
	"lingcard-go/dto/log"
)

type LogRepository struct {
	db *gorm.DB
}

func New(db *gorm.DB) *LogRepository {
	return &LogRepository{
		db: db,
	}
}

func (r *LogRepository) Insert(dto log.LogDTO) error {
	err := r.db.Exec("INSERT INTO logs (time, duration, user_agent, url , ip) VALUES (?, ?, ?, ?, ?)", dto.Time, dto.Duration, dto.UserAgent, dto.URL, dto.IP).Error
	return err
}
