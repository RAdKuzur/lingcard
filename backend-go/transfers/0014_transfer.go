package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0014_it_word_dataset",
		ToTransfer: true,
		Up:         upItWordDataset,
	})
}

func upItWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"UPDATE languages SET is_active = true WHERE code = 'it'",
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"it"},
		"it": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"it", "ru"},
		{"ru", "it"},
	}

	return runTransformPairs(pairs)
}
