package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0015_ga_word_dataset",
		ToTransfer: true,
		Up:         upGaWordDataset,
	})
}

func upGaWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"INSERT INTO languages (name, code, is_active) VALUES (?, ?, ?)",
		"Gaeilge", "ga", true,
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"ga"},
		"ga": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"ga", "ru"},
		{"ru", "ga"},
	}

	return runTransformPairs(pairs)
}
