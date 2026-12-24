package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0010_hy_ka_word_dataset",
		ToTransfer: true,
		Up:         upHyKaWordDataset,
	})
}

func upHyKaWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"UPDATE languages SET is_active = true WHERE code IN ('hy', 'ka')",
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"hy", "ka"},
		"hy": {"ru"},
		"ka": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"ka", "ru"},
		{"ru", "ka"},
		{"hy", "ru"},
		{"ru", "hy"},
	}

	return runTransformPairs(pairs)
}
