package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0012_ur_hi_word_dataset",
		ToTransfer: true,
		Up:         upUrHiWordDataset,
	})
}

func upUrHiWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"UPDATE languages SET is_active = true WHERE code IN ('ur', 'hi')",
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"ur", "hi"},
		"ur": {"ru"},
		"hi": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"hi", "ru"},
		{"ru", "hi"},
		{"ur", "ru"},
		{"ru", "ur"},
	}

	return runTransformPairs(pairs)
}
