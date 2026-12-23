package book

type BookDTO struct {
	ID       int    `json:"id"`
	Author   string `json:"author"`
	Title    string `json:"title"`
	Year     int    `json:"year"`
	Language string `json:"language"`
}

type ChapterDTO struct {
	ID     int    `json:"id"`
	Name   string `json:"name"`
	Number int    `json:"number"`
}

type BookExtendedDTO struct {
	ID       int          `json:"id"`
	Author   string       `json:"author"`
	Title    string       `json:"title"`
	Year     int          `json:"year"`
	Language string       `json:"language"`
	Chapters []ChapterDTO `json:"chapters"`
}

type ChapterExtendedDTO struct {
	ID      int    `json:"id"`
	Author  string `json:"author"`
	Book    string `json:"book"`
	Name    string `json:"name"`
	Number  int    `json:"number"`
	Content string `json:"content"`
}
