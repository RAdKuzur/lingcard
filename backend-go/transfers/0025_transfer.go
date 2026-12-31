package transfers

import (
	"gorm.io/gorm"
	"log"
	"os"
	"os/exec"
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

	log.Printf("Запуск: uploadBook --name=old-testament/genesis/genesis-ch2")
	cmd := exec.Command(binPath, "--name=old-testament/genesis/genesis-ch2")
	cmd.Dir = root

	out, err := cmd.CombinedOutput()
	if err != nil {
		log.Printf("Ошибка: %v\n%s", err, string(out))
		return err
	}
	log.Printf("%s", string(out))
	return nil
}
