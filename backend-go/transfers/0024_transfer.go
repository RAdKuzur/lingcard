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
		Name:       "t_0024_init_old_testament",
		ToTransfer: true,
		Up:         upInitOldTestament,
	})
}

func upInitOldTestament(db *gorm.DB) error {
	root, err := os.Getwd()
	if err != nil {
		return err
	}

	binPath := filepath.Join(root, "uploadBook.exe")
	if _, err := os.Stat(binPath); os.IsNotExist(err) {
		return RunTransformBooksWithGoRun(root, "old-testament/genesis/genesis-ch1")
	}

	log.Printf("Запуск: uploadBook --name=old-testament/genesis/genesis-ch1")
	cmd := exec.Command(binPath, "--name=old-testament/genesis/genesis-ch1")
	cmd.Dir = root

	out, err := cmd.CombinedOutput()
	if err != nil {
		log.Printf("Ошибка: %v\n%s", err, string(out))
		return err
	}
	log.Printf("%s", string(out))
	return nil
}
