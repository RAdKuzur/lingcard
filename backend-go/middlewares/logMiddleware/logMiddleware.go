package logMiddleware

import (
	"lingcard-go/dto/log"
	"lingcard-go/repositories/logRepository"
	log2 "log"
	"net/http"
	"time"
)

type LogMiddleware struct {
	logRepository *logRepository.LogRepository
}

func New(logRepository *logRepository.LogRepository) *LogMiddleware {
	return &LogMiddleware{logRepository: logRepository}
}

func (m *LogMiddleware) Handle(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		before := time.Now()
		next.ServeHTTP(w, r)
		after := time.Now()

		dto := log.LogDTO{
			Time:      before,
			Duration:  int(after.Sub(before).Milliseconds()),
			UserAgent: r.UserAgent(),
			URL:       r.RequestURI,
			IP:        r.Header.Get("X-Real-IP"),
		}

		go func() {
			err := m.logRepository.Insert(dto)
			if err != nil {
				log2.Fatal("Error")
			}
		}()
	})
}
