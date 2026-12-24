package transfers

import (
	"log"
	"os"
	"os/exec"
	"path/filepath"

	"gorm.io/gorm"
)

func init() {
	Register(Transfer{
		Name:       "t_0006_init_book_dataset",
		ToTransfer: true,
		Up:         upInitBookDataset,
	})
}

func upInitBookDataset(db *gorm.DB) error {
	root, err := os.Getwd()
	if err != nil {
		return err
	}

	binPath := filepath.Join(root, "uploadBook.exe")
	if _, err := os.Stat(binPath); os.IsNotExist(err) {
		return runTransformBooksWithGoRun(root, "abai_kara_sozder")
	}

	log.Printf("Запуск: uploadBook --name=abai_kara_sozder")
	cmd := exec.Command(binPath, "--name=abai_kara_sozder")
	cmd.Dir = root

	out, err := cmd.CombinedOutput()
	if err != nil {
		log.Printf("Ошибка: %v\n%s", err, string(out))
		return err
	}
	log.Printf("%s", string(out))
	return nil
}

func runTransformBooksWithGoRun(root, name string) error {
	cmd := exec.Command("go", "run", "commands/uploadBook.go", "--name="+name)
	cmd.Dir = root

	out, err := cmd.CombinedOutput()
	if err != nil {
		log.Printf("Ошибка: %v\n%s", err, string(out))
		return err
	}
	log.Printf("%s", string(out))
	return nil
}
