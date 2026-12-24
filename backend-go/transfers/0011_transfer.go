package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0011_mn_word_dataset",
		ToTransfer: true,
		Up:         upMnWordDataset,
	})
}

func upMnWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"UPDATE languages SET is_active = true WHERE code = 'mn'",
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"mn"},
		"mn": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"mn", "ru"},
		{"ru", "mn"},
	}

	return runTransformPairs(pairs)
}
