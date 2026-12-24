package transfers

import (
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0018_turkic_word_dataset",
		ToTransfer: true,
		Up:         upTurkicWordDataset,
	})
}

var turkicCodes = []struct {
	Code string
	Name string
}{
	{"az", "Azərbaycanca"},
	{"ba", "Башҡортса"},
	{"ky", "Кыргызча"},
	{"tt", "Татарча"},
	{"tyv", "Тыва дыл"},
	{"tr", "Türkçe"},
	{"tk", "Türkmençe"},
	{"ug", "ئۇيغۇرچە"},
	{"cv", "Чӑвашла"},
	{"sah", "Саха тыла"},
}

func upTurkicWordDataset(db *gorm.DB) error {
	for _, l := range turkicCodes {
		var count int64
		if err := db.Raw("SELECT COUNT(*) FROM languages WHERE code = ?", l.Code).Scan(&count).Error; err != nil {
			return err
		}

		if count > 0 {
			if err := db.Exec("UPDATE languages SET is_active = true WHERE code = ?", l.Code).Error; err != nil {
				return err
			}
		} else {
			if err := db.Exec(
				"INSERT INTO languages (name, code, is_active) VALUES (?, ?, ?)",
				l.Name, l.Code, true,
			).Error; err != nil {
				return err
			}
		}
	}

	availableCodes := map[string][]string{
		"ru": {},
	}
	for _, l := range turkicCodes {
		availableCodes["ru"] = append(availableCodes["ru"], l.Code)
		availableCodes[l.Code] = []string{"ru"}
	}

	if err := insertAvailableLanguagesSubset(db, availableCodes); err != nil {
		return err
	}

	pairs := make([][2]string, 0, len(turkicCodes)*2)
	for _, l := range turkicCodes {
		pairs = append(pairs, [2]string{"ru", l.Code})
	}
	for _, l := range turkicCodes {
		pairs = append(pairs, [2]string{l.Code, "ru"})
	}

	return runTransformPairs(pairs)
}
