package log

import "time"

type LogDTO struct {
	ID        int       `json:"id"`
	Time      time.Time `json:"time"`
	Duration  int       `json:"duration"`
	UserAgent string    `json:"user_agent"`
	URL       string    `json:"url"`
	IP        string    `json:"ip"`
}
