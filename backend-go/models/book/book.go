package book

import "time"

type Author struct {
	ID        int       `gorm:"column:id;primaryKey" json:"id"`
	Name      string    `gorm:"column:name" json:"name"`
	CreatedAt time.Time `gorm:"column:created_at" json:"created_at"`
	UpdatedAt time.Time `gorm:"column:updated_at" json:"updated_at"`
}

type Book struct {
	ID                  int       `gorm:"column:id;primaryKey" json:"id"`
	Title               string    `gorm:"column:title" json:"title"`
	Year                int       `gorm:"column:year" json:"year"`
	AuthorID            int       `gorm:"column:author_id" json:"author_id"`
	LanguageID          int       `gorm:"column:language_id" json:"language_id"`
	TranslateLanguageID int       `gorm:"column:translate_language_id" json:"translate_language_id"`
	CreatedAt           time.Time `gorm:"column:created_at" json:"created_at"`
	UpdatedAt           time.Time `gorm:"column:updated_at" json:"updated_at"`
}

type Chapter struct {
	ID        int       `gorm:"column:id;primaryKey" json:"id"`
	Number    int       `gorm:"column:number" json:"number"`
	Name      string    `gorm:"column:name" json:"name"`
	BookID    int       `gorm:"column:book_id" json:"book_id"`
	Content   string    `gorm:"column:content" json:"content"`
	CreatedAt time.Time `gorm:"column:created_at" json:"created_at"`
	UpdatedAt time.Time `gorm:"column:updated_at" json:"updated_at"`
}

func (Chapter) TableName() string {
	return "chapters"
}
func (Author) TableName() string {
	return "authors"
}
func (Book) TableName() string {
	return "books"
}
