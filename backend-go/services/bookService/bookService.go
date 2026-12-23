package bookService

import (
	"lingcard-go/dto/book"
	"lingcard-go/repositories/authorRepository"
	"lingcard-go/repositories/bookRepository"
	"lingcard-go/repositories/chapterRepository"
	"lingcard-go/repositories/languageRepository"
)

type BookService struct {
	bookRepo    *bookRepository.BookRepository
	chapterRepo *chapterRepository.ChapterRepository
	authorRepo  *authorRepository.AuthorRepository
	langRepo    *languageRepository.LanguageRepository
}

func New(bookRepo *bookRepository.BookRepository, chapterRepo *chapterRepository.ChapterRepository,
	authorRepo *authorRepository.AuthorRepository, langRepo *languageRepository.LanguageRepository) *BookService {
	return &BookService{
		bookRepo:    bookRepo,
		chapterRepo: chapterRepo,
		authorRepo:  authorRepo,
		langRepo:    langRepo,
	}
}

func (s *BookService) All() ([]book.BookDTO, error) {
	var bookDTOs = make([]book.BookDTO, 0)
	var books, err = s.bookRepo.AllWithRelations()
	if err != nil {
		return nil, err
	}
	for _, b := range books {
		author, err2 := s.authorRepo.Find(b.AuthorID)
		if err2 != nil {
			return nil, err2
		}
		lang, err3 := s.langRepo.Find(b.LanguageID)
		if err3 != nil {
			return nil, err3
		}
		var item = book.BookDTO{
			ID:       b.ID,
			Author:   author.Name,
			Title:    b.Title,
			Year:     b.Year,
			Language: lang.Code,
		}
		bookDTOs = append(bookDTOs, item)
	}
	return bookDTOs, nil
}

func (s *BookService) One(id int) (book.BookExtendedDTO, error) {
	var chapterDTOs = make([]book.ChapterDTO, 0)
	var item, err = s.bookRepo.Find(id)
	if err != nil {
		return book.BookExtendedDTO{}, err
	}
	author, err2 := s.authorRepo.Find(item.AuthorID)
	if err2 != nil {
		return book.BookExtendedDTO{}, err2
	}
	lang, err3 := s.langRepo.Find(item.LanguageID)
	if err3 != nil {
		return book.BookExtendedDTO{}, err3
	}

	chapters, err4 := s.chapterRepo.FindByBookID(item.ID)
	if err4 != nil {
		return book.BookExtendedDTO{}, err4
	}
	for _, ch := range chapters {
		chapterDTOs = append(chapterDTOs, book.ChapterDTO{
			ID:     ch.ID,
			Name:   ch.Name,
			Number: ch.Number,
		})
	}
	var bookExtendedDTO = book.BookExtendedDTO{
		ID:       item.ID,
		Author:   author.Name,
		Title:    item.Title,
		Year:     item.Year,
		Language: lang.Code,
		Chapters: chapterDTOs,
	}
	return bookExtendedDTO, nil
}

func (s *BookService) Chapter(id int) (book.ChapterExtendedDTO, error) {
	var item, err = s.chapterRepo.Find(id)
	if err != nil {
		return book.ChapterExtendedDTO{}, err
	}
	bookItem, err2 := s.bookRepo.Find(item.BookID)
	if err2 != nil {
		return book.ChapterExtendedDTO{}, err2
	}
	author, err3 := s.authorRepo.Find(bookItem.AuthorID)
	if err3 != nil {
		return book.ChapterExtendedDTO{}, err2
	}
	var bookDTO = book.ChapterExtendedDTO{
		ID:      item.ID,
		Author:  author.Name,
		Book:    bookItem.Title,
		Name:    item.Name,
		Number:  item.Number,
		Content: item.Content,
	}
	return bookDTO, nil
}
