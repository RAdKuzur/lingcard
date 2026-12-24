package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0009_uz_word_dataset",
		ToTransfer: true,
		Up:         upUzWordDataset,
	})
}

func upUzWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"UPDATE languages SET is_active = true WHERE code = 'uz'",
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"uz"},
		"uz": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"uz", "ru"},
		{"ru", "uz"},
	}

	return runTransformPairs(pairs)
}
