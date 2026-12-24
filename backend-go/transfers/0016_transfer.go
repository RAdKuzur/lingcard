package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0016_northern_eu_word_dataset",
		ToTransfer: true,
		Up:         upNorthernEuWordDataset,
	})
}

func upNorthernEuWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"UPDATE languages SET is_active = true WHERE code IN ('da', 'fi', 'pl', 'sv', 'no')",
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"da", "fi", "pl", "sv", "no"},
		"da": {"ru"},
		"fi": {"ru"},
		"pl": {"ru"},
		"sv": {"ru"},
		"no": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"ru", "da"},
		{"ru", "fi"},
		{"ru", "pl"},
		{"ru", "sv"},
		{"ru", "no"},
		{"da", "ru"},
		{"fi", "ru"},
		{"pl", "ru"},
		{"sv", "ru"},
		{"no", "ru"},
	}

	return runTransformPairs(pairs)
}
