package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0019_el_tg_sr_hu_is_fa_word_dataset",
		ToTransfer: true,
		Up:         upElTgSrHuIsFaWordDataset,
	})
}

func upElTgSrHuIsFaWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"UPDATE languages SET is_active = true WHERE code IN ('el', 'tg', 'sr', 'hu', 'fa')",
	).Error; err != nil {
		return err
	}

	if err := db.Exec(
		"INSERT INTO languages (name, code, is_active) VALUES (?, ?, ?)",
		"íslenska", "is", true,
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"el", "tg", "sr", "hu", "is", "fa"},
		"el": {"ru"},
		"tg": {"ru"},
		"sr": {"ru"},
		"hu": {"ru"},
		"is": {"ru"},
		"fa": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"ru", "el"},
		{"ru", "tg"},
		{"ru", "sr"},
		{"ru", "hu"},
		{"ru", "is"},
		{"ru", "fa"},
		{"el", "ru"},
		{"tg", "ru"},
		{"sr", "ru"},
		{"hu", "ru"},
		{"is", "ru"},
		{"fa", "ru"},
	}

	return runTransformPairs(pairs)
}
