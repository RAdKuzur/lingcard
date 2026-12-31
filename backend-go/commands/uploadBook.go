package main

import (
	"encoding/json"
	"errors"
	"flag"
	"lingcard-go/helpers/database"
	"log"
	"os"
	"path/filepath"

	"gorm.io/gorm"
)

func main() {
	name := flag.String("name", "", "имя файла книги (без .json)")
	flag.Parse()

	if *name == "" {
		log.Println("No name option!")
		return
	}

	db := database.New()
	gormDB := db.Connect()
	defer db.Close()

	baseFilePath := filepath.Join("data", "books")
	bookPath := filepath.Join(baseFilePath, *name+".json")

	if _, err := os.Stat(bookPath); os.IsNotExist(err) {
		log.Println("Book does not exist!")
		return
	}

	if err := processBook(gormDB, bookPath); err != nil {
		log.Printf("Ошибка: %v", err)
	}
}

type bookJSON struct {
	Author            string          `json:"author"`
	Language          string          `json:"language"`
	TranslateLanguage string          `json:"translateLanguage"`
	Title             string          `json:"title"`
	Year              int             `json:"year"`
	Chapters          json.RawMessage `json:"chapters"`
}

type chapterJSON struct {
	Number  int    `json:"number"`
	Name    string `json:"name"`
	Content string `json:"content"`
}

func processBook(db *gorm.DB, bookPath string) error {
	data, err := os.ReadFile(bookPath)
	if err != nil {
		return err
	}

	var book bookJSON
	if err := json.Unmarshal(data, &book); err != nil {
		return err
	}

	var chapters []chapterJSON
	if len(book.Chapters) > 0 {
		var chaptersStr string
		if err := json.Unmarshal(book.Chapters, &chaptersStr); err == nil {
			if err := json.Unmarshal([]byte(chaptersStr), &chapters); err != nil {
				return err
			}
		} else {
			if err := json.Unmarshal(book.Chapters, &chapters); err != nil {
				return err
			}
		}
	}

	return db.Transaction(func(tx *gorm.DB) error {
		var langID, translateLangID int64
		if err := tx.Raw("SELECT id FROM languages WHERE code = ? LIMIT 1", book.Language).Scan(&langID).Error; err != nil {
			return err
		}
		if err := tx.Raw("SELECT id FROM languages WHERE code = ? LIMIT 1", book.TranslateLanguage).Scan(&translateLangID).Error; err != nil {
			return err
		}
		if langID == 0 || translateLangID == 0 {
			return errLangNotFound(book.Language + "/" + book.TranslateLanguage)
		}

		var authorID int64
		if err := tx.Raw("SELECT id FROM authors WHERE name = ? LIMIT 1", book.Author).Scan(&authorID).Error; err != nil {
			return err
		}
		if authorID == 0 {
			if err := tx.Raw(
				"INSERT INTO authors (name) VALUES (?) RETURNING id",
				book.Author,
			).Scan(&authorID).Error; err != nil {
				return err
			}
		}

		var bookID int64
		err := tx.Raw(`SELECT id FROM books WHERE title = ? LIMIT 1`, book.Title).Scan(&bookID).Error
		if err != nil && !errors.Is(err, gorm.ErrRecordNotFound) {
			return err
		}

		if bookID == 0 {
			err = tx.Raw(`
				INSERT INTO books (author_id, language_id, title, year, translate_language_id)
				VALUES (?, ?, ?, ?, ?) RETURNING id
    		`, authorID, langID, book.Title, book.Year, translateLangID).Scan(&bookID).Error
			if err != nil {
				return err
			}
		}

		if len(chapters) > 0 {
			query := "INSERT INTO chapters (book_id, number, name, content) VALUES "
			args := make([]any, 0, len(chapters)*4)
			for i, ch := range chapters {
				if i > 0 {
					query += ","
				}
				query += "(?, ?, ?, ?)"
				args = append(args, bookID, ch.Number, ch.Name, ch.Content)
			}
			if err := tx.Exec(query, args...).Error; err != nil {
				return err
			}
		}

		return nil
	})
}

func errLangNotFound(code string) error {
	return &langNotFoundError{code: code}
}

type langNotFoundError struct{ code string }

func (e *langNotFoundError) Error() string {
	return "язык не найден: " + e.code
}
