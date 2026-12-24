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
		Name:       "t_0002_init_word_dataset",
		ToTransfer: true,
		Up:         upInitWordDataset,
	})
}

func upInitWordDataset(db *gorm.DB) error {
	codes := map[string][]string{
		"ru": {"kk", "en", "fr", "zh", "de", "es", "ja", "ko", "pt", "ar"},
		"kk": {"ru", "en", "fr", "zh", "de", "es", "ja", "ko", "pt", "ar"},
		"en": {"ru", "kk", "fr", "zh", "de", "es", "ja", "ko", "pt", "ar"},
		"fr": {"ru", "kk", "en", "zh", "de", "es", "ja", "ko", "pt", "ar"},
		"zh": {"ru", "kk", "en", "fr", "de", "es", "ja", "ko", "pt", "ar"},
		"de": {"ru", "kk", "en", "fr", "zh", "es", "ja", "ko", "pt", "ar"},
		"es": {"ru", "kk", "en", "fr", "zh", "de", "ja", "ko", "pt", "ar"},
		"ja": {"ru", "kk", "en", "fr", "zh", "de", "es", "ko", "pt", "ar"},
		"ko": {"ru", "kk", "en", "fr", "zh", "de", "es", "ja", "pt", "ar"},
		"pt": {"ru", "kk", "en", "fr", "zh", "de", "es", "ja", "ko", "ar"},
		"ar": {"ru", "kk", "fr", "zh", "de", "es", "ja", "ko", "pt"},
	}

	root, err := os.Getwd()
	if err != nil {
		return err
	}

	binPath := filepath.Join(root, "uploadPackage.exe") // Windows
	if _, err := os.Stat(binPath); os.IsNotExist(err) {
		return runWithGoRun(root, codes)
	}

	for baseCode, targets := range codes {
		for _, targetCode := range targets {
			log.Printf("Запуск: uploadPackage --base=%s --target=%s", baseCode, targetCode)

			cmd := exec.Command(binPath, "--base="+baseCode, "--target="+targetCode)
			cmd.Dir = root

			out, err := cmd.CombinedOutput()
			if err != nil {
				log.Printf("Ошибка %s -> %s: %v\n%s", baseCode, targetCode, err, string(out))
				continue
			}
			log.Printf("%s", string(out))
		}
	}
	return nil
}

func runWithGoRun(root string, codes map[string][]string) error {
	for baseCode, targets := range codes {
		for _, targetCode := range targets {
			cmd := exec.Command("go", "run", "commands/uploadPackage.go",
				"--base="+baseCode,
				"--target="+targetCode,
			)
			cmd.Dir = root

			out, err := cmd.CombinedOutput()
			if err != nil {
				log.Printf("Ошибка %s -> %s: %v\n%s", baseCode, targetCode, err, string(out))
				continue
			}
			log.Printf("%s", string(out))
		}
	}
	return nil
}
