package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0020_balkan_word_dataset",
		ToTransfer: true,
		Up:         upBalkanWordDataset,
	})
}

func upBalkanWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"UPDATE languages SET is_active = true WHERE code IN ('bs', 'hr', 'mk', 'ro', 'sq')",
	).Error; err != nil {
		return err
	}

	if err := db.Exec(
		"INSERT INTO languages (name, code, is_active) VALUES (?, ?, ?)",
		"Български", "bg", true,
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"bs", "hr", "mk", "ro", "sq", "bg"},
		"bs": {"ru"},
		"hr": {"ru"},
		"mk": {"ru"},
		"ro": {"ru"},
		"sq": {"ru"},
		"bg": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"ru", "bs"},
		{"ru", "hr"},
		{"ru", "mk"},
		{"ru", "ro"},
		{"ru", "sq"},
		{"ru", "bg"},
		{"bs", "ru"},
		{"hr", "ru"},
		{"mk", "ru"},
		{"ro", "ru"},
		{"sq", "ru"},
		{"bg", "ru"},
	}

	return runTransformPairs(pairs)
}
