package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0004_init_word_hy_ka_dataset",
		ToTransfer: true,
		Up:         upInitWordHyKaDataset,
	})
}

func upInitWordHyKaDataset(db *gorm.DB) error {
	if err := db.Exec("UPDATE languages SET is_active = true WHERE code IN ('hy', 'ka')").Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"en": {"hy", "ka"},
		"ka": {"en"},
		"hy": {"en"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"hy", "en"},
		{"en", "hy"},
		{"ka", "en"},
		{"en", "ka"},
	}

	return runTransformPairs(pairs)
}
