package transfers

import (
	"gorm.io/gorm"
	"os"
	"path/filepath"
)

func init() {
	Register(Transfer{
		Name:       "t_0025_old_testament",
		ToTransfer: true,
		Up:         upCh2GenesisOldTestament,
	})
}

func upCh2GenesisOldTestament(db *gorm.DB) error {
	root, err := os.Getwd()
	if err != nil {
		return err
	}

	binPath := filepath.Join(root, "uploadBook.exe")
	if _, err := os.Stat(binPath); os.IsNotExist(err) {
		return RunTransformBooksWithGoRun(root, "old-testament/genesis/genesis-ch2")
	}
	return nil
}
