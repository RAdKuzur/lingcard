package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0021_cs_id_nl_sk_sl_sw_word_dataset",
		ToTransfer: true,
		Up:         upCsIdNlSkSlSwWordDataset,
	})
}

func upCsIdNlSkSlSwWordDataset(db *gorm.DB) error {
	if err := db.Exec(
		"UPDATE languages SET is_active = true WHERE code IN ('cs', 'id', 'nl', 'sk')",
	).Error; err != nil {
		return err
	}

	if err := db.Exec(
		"INSERT INTO languages (name, code, is_active) VALUES (?, ?, ?)",
		"Kiswahili", "sw", true,
	).Error; err != nil {
		return err
	}
	if err := db.Exec(
		"INSERT INTO languages (name, code, is_active) VALUES (?, ?, ?)",
		"Slovenščina", "sl", true,
	).Error; err != nil {
		return err
	}

	availableCodes := map[string][]string{
		"ru": {"cs", "id", "nl", "sk", "sw", "sl"},
		"cs": {"ru"},
		"id": {"ru"},
		"nl": {"ru"},
		"sk": {"ru"},
		"sw": {"ru"},
		"sl": {"ru"},
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := [][2]string{
		{"ru", "cs"},
		{"ru", "id"},
		{"ru", "nl"},
		{"ru", "sk"},
		{"ru", "sw"},
		{"ru", "sl"},
		{"cs", "ru"},
		{"id", "ru"},
		{"nl", "ru"},
		{"sk", "ru"},
		{"sw", "ru"},
		{"sl", "ru"},
	}

	return runTransformPairs(pairs)
}
