package transfers

import (
	"gorm.io/gorm"
	"log"
	"time"
)

func init() {
	Register(Transfer{
		Name:       "t_0001_init_language_dataset",
		ToTransfer: true,
		Up:         up,
	})
}

type langRow struct {
	Name     string
	Code     string
	IsActive bool
}

var languages = []langRow{
	{"Русский", "ru", true},
	{"Қазақша", "kk", true},
	{"English", "en", true},
	{"Español", "es", true},
	{"Français", "fr", true},
	{"Deutsch", "de", true},
	{"Italiano", "it", false},
	{"Português", "pt", true},
	{"Nederlands", "nl", false},
	{"Polski", "pl", false},
	{"Українська", "uk", false},
	{"中文", "zh", true},
	{"日本語", "ja", true},
	{"한국어", "ko", true},
	{"العربية", "ar", true},
	{"हिन्दी", "hi", false},
	{"Türkçe", "tr", false},
	{"Tiếng Việt", "vi", false},
	{"ไทย", "th", false},
	{"Bahasa Indonesia", "id", false},
	{"Suomi", "fi", false},
	{"Svenska", "sv", false},
	{"Norsk", "no", false},
	{"Dansk", "da", false},
	{"Čeština", "cs", false},
	{"Magyar", "hu", false},
	{"Română", "ro", false},
	{"Slovenčina", "sk", false},
	{"Ελληνικά", "el", false},
	{"עברית", "he", false},
	{"فارسی", "fa", false},
	{"اردو", "ur", false},
	{"Монгол", "mn", false},
	{"ქართული", "ka", false},
	{"Հայերեն", "hy", false},
	{"Azərbaycan dili", "az", false},
	{"Oʻzbekcha", "uz", false},
	{"Тоҷикӣ", "tg", false},
	{"Кыргызча", "ky", false},
	{"Latviešu", "lv", false},
	{"Lietuvių", "lt", false},
	{"Eesti", "et", false},
	{"Shqip", "sq", false},
	{"Македонски", "mk", false},
	{"Српски", "sr", false},
	{"Hrvatski", "hr", false},
	{"Bosanski", "bs", false},
}

var availableCodes = map[string][]string{
	"ru": {"kk", "en", "fr", "zh", "de", "es", "ja", "ko", "pt", "ar"},
	"kk": {"ru", "en", "fr", "zh", "de", "es", "ja", "ko", "pt", "ar"},
	"en": {"ru", "kk", "fr", "zh", "de", "es", "ja", "ko", "pt", "ar"},
	"fr": {"ru", "kk", "en", "zh", "de", "es", "ja", "ko", "pt", "ar"},
	"zh": {"ru", "kk", "en", "fr", "de", "es", "ja", "ko", "pt", "ar"},
	"de": {"ru", "kk", "en", "fr", "zh", "es", "ja", "ko", "pt", "ar"},
	"es": {"ru", "kk", "en", "fr", "zh", "de", "ja", "ko", "pt", "ar"},
	"ja": {"ru", "kk", "en", "fr", "zh", "de", "es", "ko", "pt", "ar"},
	"ko": {"ru", "kk", "en", "fr", "zh", "de", "es", "ja", "pt", "ar"},
	"pt": {"ru", "kk", "en", "fr", "zh", "de", "es", "ja", "ko", "ar"},
	"ar": {"ru", "kk", "fr", "zh", "de", "es", "ja", "ko", "pt"},
}

func up(db *gorm.DB) error {
	return db.Transaction(func(tx *gorm.DB) error {
		if err := insertLanguages(tx); err != nil {
			return err
		}

		if err := insertAvailableLanguages(tx); err != nil {
			return err
		}

		return nil
	})
}

func insertLanguages(tx *gorm.DB) error {
	if len(languages) == 0 {
		return nil
	}

	now := time.Now()

	query := "INSERT INTO languages (name, code, is_active) VALUES "
	args := make([]any, 0, len(languages)*3)

	for i, l := range languages {
		if i > 0 {
			query += ","
		}
		query += "(?, ?, ?)"
		args = append(args, l.Name, l.Code, l.IsActive)
	}
	_ = now

	return tx.Exec(query, args...).Error
}

func insertAvailableLanguages(tx *gorm.DB) error {
	rows, err := tx.Raw("SELECT id, code FROM languages").Rows()
	if err != nil {
		return err
	}
	defer rows.Close()

	langByCode := make(map[string]int64)
	for rows.Next() {
		var id int64
		var code string
		if err := rows.Scan(&id, &code); err != nil {
			return err
		}
		langByCode[code] = id
	}
	if err := rows.Err(); err != nil {
		return err
	}

	type pair struct {
		BaseID   int64
		TargetID int64
	}
	var pairs []pair

	for baseCode, targets := range availableCodes {
		baseID, ok := langByCode[baseCode]
		if !ok {
			log.Printf("Предупреждение: язык %s не найден в languages", baseCode)
			continue
		}
		for _, targetCode := range targets {
			targetID, ok := langByCode[targetCode]
			if !ok {
				log.Printf("Предупреждение: язык %s не найден в languages", targetCode)
				continue
			}
			pairs = append(pairs, pair{BaseID: baseID, TargetID: targetID})
		}
	}

	if len(pairs) == 0 {
		return nil
	}

	query := "INSERT INTO available_languages (base_language_id, target_language_id) VALUES "
	args := make([]any, 0, len(pairs)*2)
	for i, p := range pairs {
		if i > 0 {
			query += ","
		}
		query += "(?, ?)"
		args = append(args, p.BaseID, p.TargetID)
	}

	return tx.Exec(query, args...).Error
}
