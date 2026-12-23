package rule

type RuleDTO struct {
	ID             int    `json:"id"`
	Language       string `json:"language"`
	TargetLanguage string `json:"target_language"`
	Number         int    `json:"number"`
	Title          string `json:"title"`
	Content        string `json:"content"`
}
