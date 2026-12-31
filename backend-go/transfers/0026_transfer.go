package transfers

import (
	"gorm.io/gorm"
	"os"
	"path/filepath"
)

func init() {
	Register(Transfer{
		Name:       "t_0026_old_testament",
		ToTransfer: true,
		Up:         upChGenesisOldTestament,
	})
}

func upChGenesisOldTestament(db *gorm.DB) error {
	var chapters = []string{
		"old-testament/genesis/genesis-ch3",
		"old-testament/genesis/genesis-ch4",
		"old-testament/genesis/genesis-ch5",
		"old-testament/genesis/genesis-ch6",
		"old-testament/genesis/genesis-ch7",
		"old-testament/genesis/genesis-ch8",
		"old-testament/genesis/genesis-ch9",
		"old-testament/genesis/genesis-ch10",
		"old-testament/genesis/genesis-ch11",
		"old-testament/genesis/genesis-ch12",
		"old-testament/genesis/genesis-ch13",
		"old-testament/genesis/genesis-ch14",
		"old-testament/genesis/genesis-ch15",
		"old-testament/genesis/genesis-ch16",
		"old-testament/genesis/genesis-ch17",
		"old-testament/genesis/genesis-ch18",
		"old-testament/genesis/genesis-ch19",
		"old-testament/genesis/genesis-ch20",
	}

	for _, chapter := range chapters {
		root, err := os.Getwd()
		if err != nil {
			return err
		}
		binPath := filepath.Join(root, "uploadBook.exe")
		if _, err := os.Stat(binPath); os.IsNotExist(err) {
			err := RunTransformBooksWithGoRun(root, chapter)
			if err != nil {
				return err
			}
		}
	}
	return nil
}
