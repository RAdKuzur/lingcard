package authorRepository

import (
	"gorm.io/gorm"
	"lingcard-go/models/book"
)

type AuthorRepository struct {
	db *gorm.DB
}

func New(db *gorm.DB) *AuthorRepository {
	return &AuthorRepository{
		db: db,
	}
}

func (r *AuthorRepository) Find(id int) (book.Author, error) {
	var item book.Author
	err := r.db.Raw("SELECT * FROM authors WHERE id = ?", id).Scan(&item).Error
	return item, err
}
