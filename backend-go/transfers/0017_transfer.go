package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0017_south_asia_word_dataset",
		ToTransfer: true,
		Up:         upSouthAsiaWordDataset,
	})
}

func upSouthAsiaWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"UPDATE languages SET is_active = true WHERE code IN ('th', 'vi')",
	).Error; err != nil {
		return err
	}

	if err := db.Exec(
		"INSERT INTO languages (name, code, is_active) VALUES (?, ?, ?)",
		"বাংলা", "bn", true,
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"bn", "th", "vi"},
		"bn": {"ru"},
		"th": {"ru"},
		"vi": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"ru", "bn"},
		{"ru", "th"},
		{"ru", "vi"},
		{"bn", "ru"},
		{"th", "ru"},
		{"vi", "ru"},
	}

	return runTransformPairs(pairs)
}
