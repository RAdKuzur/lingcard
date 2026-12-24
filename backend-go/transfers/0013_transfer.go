package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0013_he_word_dataset",
		ToTransfer: true,
		Up:         upHeWordDataset,
	})
}

func upHeWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"UPDATE languages SET is_active = true WHERE code = 'he'",
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"he"},
		"he": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"he", "ru"},
		{"ru", "he"},
	}

	return runTransformPairs(pairs)
}
