package transfers

import (
	"gorm.io/gorm"
	"os"
	"path/filepath"
)

func init() {
	Register(Transfer{
		Name:       "t_0027_old_testament",
		ToTransfer: true,
		Up:         upChGenesisPart2OldTestament,
	})
}

func upChGenesisPart2OldTestament(db *gorm.DB) error {
	var chapters = []string{
    	"old-testament/genesis/genesis-ch21",
    	"old-testament/genesis/genesis-ch22",
    	"old-testament/genesis/genesis-ch23",
    	"old-testament/genesis/genesis-ch24",
    	"old-testament/genesis/genesis-ch25",
    	"old-testament/genesis/genesis-ch26",
    	"old-testament/genesis/genesis-ch27",
    	"old-testament/genesis/genesis-ch28",
    	"old-testament/genesis/genesis-ch29",
    	"old-testament/genesis/genesis-ch30",
    	"old-testament/genesis/genesis-ch31",
    	"old-testament/genesis/genesis-ch32",
    	"old-testament/genesis/genesis-ch33",
    	"old-testament/genesis/genesis-ch34",
    	"old-testament/genesis/genesis-ch35",
    	"old-testament/genesis/genesis-ch36",
    	"old-testament/genesis/genesis-ch37",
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
