package bookRepository

import (
	"gorm.io/gorm"
	"lingcard-go/models/book"
)

type BookRepository struct {
	db *gorm.DB
}

func New(db *gorm.DB) *BookRepository {
	return &BookRepository{
		db: db,
	}
}

func (r *BookRepository) AllWithRelations() ([]book.Book, error) {
	var items []book.Book
	err := r.db.Raw("SELECT * FROM books").Scan(&items).Error
	return items, err
}

func (r *BookRepository) Find(id int) (book.Book, error) {
	var item book.Book
	err := r.db.Raw("SELECT * FROM books WHERE id = ?", id).Scan(&item).Error
	return item, err
}
