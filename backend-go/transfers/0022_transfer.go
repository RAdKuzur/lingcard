package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0022_uk_word_dataset",
		ToTransfer: true,
		Up:         upUkWordDataset,
	})
}

func upUkWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"UPDATE languages SET is_active = true WHERE code = 'uk'",
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"uk"},
		"uk": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"ru", "uk"},
		{"uk", "ru"},
	}

	return runTransformPairs(pairs)
}
