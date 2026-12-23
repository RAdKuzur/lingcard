package rule

import "time"

type Rule struct {
	ID               int       `gorm:"column:id;primaryKey" json:"id"`
	LanguageID       int       `gorm:"column:language_id" json:"language_id"`
	TargetLanguageID int       `gorm:"column:target_language_id" json:"target_language_id"`
	Number           int       `gorm:"column:number" json:"number"`
	Title            string    `gorm:"column:title" json:"title"`
	Content          string    `gorm:"column:content" json:"content"`
	CreatedAt        time.Time `gorm:"column:created_at" json:"created_at"`
	UpdatedAt        time.Time `gorm:"column:updated_at" json:"updated_at"`
}

func (Rule) TableName() string {
	return "rules"
}
