package transfers

import (
	"gorm.io/gorm"
	"log"
	"os"
	"os/exec"
	"path/filepath"
)

type Transfer struct {
	Name       string
	ToTransfer bool
	Up         func(db *gorm.DB) error
}

var All []Transfer

func Register(t Transfer) {
	All = append(All, t)
}

func insertAvailableLanguagesSubset(db *gorm.DB, availableCodes map[string][]string) error {
	rows, err := db.Raw("SELECT id, code FROM languages").Rows()
	if err != nil {
		return err
	}
	defer rows.Close()

	langByCode := make(map[string]int64)
	for rows.Next() {
		var id int64
		var code string
		if err := rows.Scan(&id, &code); err != nil {
			return err
		}
		langByCode[code] = id
	}
	if err := rows.Err(); err != nil {
		return err
	}

	type pair struct {
		BaseID   int64
		TargetID int64
	}
	var pairs []pair

	for baseCode, targets := range availableCodes {
		baseID, ok := langByCode[baseCode]
		if !ok {
			log.Printf("Предупреждение: язык %s не найден", baseCode)
			continue
		}
		for _, targetCode := range targets {
			targetID, ok := langByCode[targetCode]
			if !ok {
				log.Printf("Предупреждение: язык %s не найден", targetCode)
				continue
			}
			pairs = append(pairs, pair{BaseID: baseID, TargetID: targetID})
		}
	}

	if len(pairs) == 0 {
		return nil
	}

	query := "INSERT INTO available_languages (base_language_id, target_language_id) VALUES "
	args := make([]any, 0, len(pairs)*2)
	for i, p := range pairs {
		if i > 0 {
			query += ","
		}
		query += "(?, ?)"
		args = append(args, p.BaseID, p.TargetID)
	}

	return db.Exec(query, args...).Error
}

func runTransformPairs(pairs [][2]string) error {
	root, err := os.Getwd()
	if err != nil {
		return err
	}

	binPath := filepath.Join(root, "uploadPackage.exe")
	if _, err := os.Stat(binPath); os.IsNotExist(err) {
		return runTransformPairsWithGoRun(root, pairs)
	}

	for _, p := range pairs {
		baseCode, targetCode := p[0], p[1]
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
	return nil
}

func runTransformPairsWithGoRun(root string, pairs [][2]string) error {
	for _, p := range pairs {
		baseCode, targetCode := p[0], p[1]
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
	return nil
}

func errLangNotFound(code string) error {
	return &langNotFoundError{code: code}
}

func RunTransformBooksWithGoRun(root, name string) error {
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
