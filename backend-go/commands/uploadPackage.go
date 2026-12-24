package main

import (
	"bufio"
	"encoding/json"
	"flag"
	"lingcard-go/helpers/database"
	"log"
	"os"
	"strings"
	"time"

	"gorm.io/gorm"
)

type Config struct {
	Base   string
	Target string
}

func main() {
	base := flag.String("base", "", "базовый язык (например, en)")
	target := flag.String("target", "", "целевой язык (например, ru)")
	flag.Parse()

	if *base == "" || *target == "" {
		log.Fatal("Использование: uploadPackage --base=en --target=ru")
	}

	cfg := Config{Base: *base, Target: *target}

	db := database.New()
	gormDB := db.Connect()
	defer db.Close()

	RunTransform(gormDB, cfg)
}

func RunTransform(db *gorm.DB, cfg Config) {
	if cfg.Base == "" || cfg.Target == "" {
		log.Println("No base or target option")
		return
	}

	baseFilePath := "data/filtered"

	firstLanguage, err := getLanguageByCode(db, cfg.Base)
	if err != nil {
		log.Fatalf("Ошибка получения языка %s: %v", cfg.Base, err)
	}
	secondLanguage, err := getLanguageByCode(db, cfg.Target)
	if err != nil {
		log.Fatalf("Ошибка получения языка %s: %v", cfg.Target, err)
	}
	if firstLanguage == nil || secondLanguage == nil {
		log.Println("No first base or target language")
		return
	}

	filePath := baseFilePath + "/" + cfg.Base + "/" + cfg.Target + ".jsonl"
	processFileWithBatchInsert(db, filePath, firstLanguage.ID, secondLanguage.ID, cfg.Base, cfg.Target)
}

type Language struct {
	ID   int64
	Code string
}

func getLanguageByCode(db *gorm.DB, code string) (*Language, error) {
	var lang Language
	err := db.Raw("SELECT id, code FROM languages WHERE code = ? LIMIT 1", code).Scan(&lang).Error
	if err != nil {
		return nil, err
	}
	if lang.ID == 0 {
		return nil, nil
	}
	return &lang, nil
}

func processFileWithBatchInsert(db *gorm.DB, filePath string, firstLanguageID, secondLanguageID int64, sourceField, targetField string) {
	const batchSize = 1000

	wordsBatch := make([]map[string]any, 0, batchSize)
	translationsBatch := make([]map[string]any, 0, batchSize)

	f, err := os.Open(filePath)
	if err != nil {
		log.Printf("Не удалось открыть файл: %s (%v)\n", filePath, err)
		return
	}
	defer f.Close()

	scanner := bufio.NewScanner(f)
	scanner.Buffer(make([]byte, 0, 64*1024), 10*1024*1024)

	lineNumber := 0
	for scanner.Scan() {
		lineNumber++
		line := scanner.Text()

		var word map[string]any
		if err := json.Unmarshal([]byte(line), &word); err != nil {
			log.Printf("Ошибка в строке %d: %v\n", lineNumber, err)
			continue
		}

		srcVal, ok := word[sourceField]
		if !ok || srcVal == nil {
			log.Printf("Ошибка в строке %d: нет поля %s\n", lineNumber, sourceField)
			continue
		}

		now := time.Now()

		wordsBatch = append(wordsBatch, map[string]any{
			"text":          srcVal,
			"transcription": word["transcription"],
			"language_id":   firstLanguageID,
			"level":         word["level"],
			"created_at":    now,
			"updated_at":    now,
		})

		translation := ""
		if v, ok := word[targetField]; ok && v != nil {
			translation = toString(v)
		}

		translationsBatch = append(translationsBatch, map[string]any{
			"translation":        translation,
			"target_language_id": secondLanguageID,
			"created_at":         now,
			"updated_at":         now,
		})

		if len(wordsBatch) >= batchSize {
			insertBatch(db, wordsBatch, translationsBatch)
			wordsBatch = wordsBatch[:0]
			translationsBatch = translationsBatch[:0]
		}
	}

	if err := scanner.Err(); err != nil {
		log.Printf("Ошибка чтения файла: %v\n", err)
	}

	if len(wordsBatch) > 0 {
		insertBatch(db, wordsBatch, translationsBatch)
	}
}

func insertBatch(db *gorm.DB, wordsBatch, translationsBatch []map[string]any) {
	if len(wordsBatch) == 0 {
		return
	}

	err := db.Transaction(func(tx *gorm.DB) error {
		if err := insertWordsBatch(tx, wordsBatch); err != nil {
			return err
		}

		wordIDs, err := getLastWordIDs(tx, len(wordsBatch))
		if err != nil {
			return err
		}

		rows := make([]map[string]any, 0, len(translationsBatch))
		for i, tr := range translationsBatch {
			if i >= len(wordIDs) {
				break
			}
			row := map[string]any{
				"word_id":            wordIDs[i],
				"translation":        tr["translation"],
				"target_language_id": tr["target_language_id"],
				"created_at":         tr["created_at"],
				"updated_at":         tr["updated_at"],
			}
			rows = append(rows, row)
		}

		if len(rows) == 0 {
			return nil
		}
		return insertWordTranslationsBatch(tx, rows)
	})

	if err != nil {
		log.Printf("Ошибка при пакетной вставке: %v\n", err)
	}
}

func insertWordsBatch(tx *gorm.DB, rows []map[string]any) error {
	if len(rows) == 0 {
		return nil
	}

	var sb strings.Builder
	sb.WriteString("INSERT INTO words (text, transcription, language_id, level, created_at, updated_at) VALUES ")

	args := make([]any, 0, len(rows)*6)
	for i, r := range rows {
		if i > 0 {
			sb.WriteString(",")
		}
		sb.WriteString("(?, ?, ?, ?, ?, ?)")
		args = append(args,
			r["text"],
			r["transcription"],
			r["language_id"],
			r["level"],
			r["created_at"],
			r["updated_at"],
		)
	}

	return tx.Exec(sb.String(), args...).Error
}

func insertWordTranslationsBatch(tx *gorm.DB, rows []map[string]any) error {
	if len(rows) == 0 {
		return nil
	}

	var sb strings.Builder
	sb.WriteString("INSERT INTO word_translations (word_id, translation, target_language_id, created_at, updated_at) VALUES ")

	args := make([]any, 0, len(rows)*5)
	for i, r := range rows {
		if i > 0 {
			sb.WriteString(",")
		}
		sb.WriteString("(?, ?, ?, ?, ?)")
		args = append(args,
			r["word_id"],
			r["translation"],
			r["target_language_id"],
			r["created_at"],
			r["updated_at"],
		)
	}

	return tx.Exec(sb.String(), args...).Error
}

func getLastWordIDs(tx *gorm.DB, n int) ([]int64, error) {
	var ids []int64
	err := tx.Raw("SELECT id FROM words ORDER BY id DESC LIMIT ?", n).Scan(&ids).Error
	if err != nil {
		return nil, err
	}

	for i, j := 0, len(ids)-1; i < j; i, j = i+1, j-1 {
		ids[i], ids[j] = ids[j], ids[i]
	}
	return ids, nil
}

func toString(v any) string {
	switch x := v.(type) {
	case string:
		return x
	default:
		b, _ := json.Marshal(x)
		return string(b)
	}
}
