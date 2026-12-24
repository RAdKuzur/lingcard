package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0008_baltic_word_dataset",
		ToTransfer: true,
		Up:         upBalticWordDataset,
	})
}

func upBalticWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"UPDATE languages SET is_active = true WHERE code IN ('et', 'lv', 'lt')",
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"et", "lv", "lt"},
		"et": {"ru"},
		"lv": {"ru"},
		"lt": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"et", "ru"},
		{"ru", "et"},
		{"lv", "ru"},
		{"ru", "lv"},
		{"lt", "ru"},
		{"ru", "lt"},
	}

	return runTransformPairs(pairs)
}
