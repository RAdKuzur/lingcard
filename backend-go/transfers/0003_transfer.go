package transfers

import (
	"golang.org/x/crypto/bcrypt"
	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0003_init_user_dataset",
		ToTransfer: true,
		Up:         upInitUserDataset,
	})
}

func upInitUserDataset(db *gorm.DB) error {
	var baseLangID, targetLangID int64

	if err := db.Raw("SELECT id FROM languages WHERE code = ? LIMIT 1", "ru").Scan(&baseLangID).Error; err != nil {
		return err
	}
	if baseLangID == 0 {
		return errLangNotFound("ru")
	}

	if err := db.Raw("SELECT id FROM languages WHERE code = ? LIMIT 1", "kk").Scan(&targetLangID).Error; err != nil {
		return err
	}
	if targetLangID == 0 {
		return errLangNotFound("kk")
	}

	hash, err := bcrypt.GenerateFromPassword([]byte("password"), bcrypt.DefaultCost)
	if err != nil {
		return err
	}

	const roleAdmin = 1

	return db.Exec(`
		INSERT INTO users (email, password, name, base_language_id, target_language_id, role, is_banned)
		VALUES (?, ?, ?, ?, ?, ?, ?)
	`,
		"drive16052003@gmail.com",
		string(hash),
		"LingCard",
		baseLangID,
		targetLangID,
		roleAdmin,
		false,
	).Error
}

type langNotFoundError struct {
	code string
}

func (e *langNotFoundError) Error() string {
	return "язык с кодом " + e.code + " не найден в таблице languages"
}
