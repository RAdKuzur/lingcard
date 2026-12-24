package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0007_lez_word_dataset",
		ToTransfer: true,
		Up:         upLezWordDataset,
	})
}

func upLezWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"INSERT INTO languages (name, code, is_active) VALUES (?, ?, ?)",
		"Лезги чӏал", "lez", true,
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru":  {"lez"},
		"lez": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"ru", "lez"},
		{"lez", "ru"},
	}

	return runTransformPairs(pairs)
}
