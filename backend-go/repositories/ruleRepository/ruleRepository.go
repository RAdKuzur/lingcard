package ruleRepository

import (
	"gorm.io/gorm"
	"lingcard-go/models/rule"
)

type RuleRepository struct {
	db *gorm.DB
}

func New(db *gorm.DB) *RuleRepository {
	return &RuleRepository{
		db: db,
	}
}

func (r *RuleRepository) GetRulesByBaseAndTarget(base, target int) ([]rule.Rule, error) {
	var items []rule.Rule
	err := r.db.Raw("SELECT * FROM rules WHERE language_id = ? AND target_language_id = ? ORDER BY number ASC", base, target).Scan(&items).Error
	return items, err
}
