package chapterRepository

import (
	"gorm.io/gorm"
	"lingcard-go/models/book"
)

type ChapterRepository struct {
	db *gorm.DB
}

func New(db *gorm.DB) *ChapterRepository {
	return &ChapterRepository{
		db: db,
	}
}

func (r *ChapterRepository) AllWithRelations() ([]book.Chapter, error) {
	var items []book.Chapter
	err := r.db.Raw("SELECT * FROM books").Scan(&items).Error
	return items, err
}

func (r *ChapterRepository) Find(id int) (book.Chapter, error) {
	var item book.Chapter
	err := r.db.Raw("SELECT * FROM chapters WHERE id = ?", id).Scan(&item).Error
	return item, err
}

func (r *ChapterRepository) FindByBookID(bookID int) ([]book.Chapter, error) {
	var item []book.Chapter
	err := r.db.Raw("SELECT * FROM chapters WHERE book_id = ? ORDER BY number ASC", bookID).Scan(&item).Error
	return item, err
}
