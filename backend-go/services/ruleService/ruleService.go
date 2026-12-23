package ruleService

import (
	"context"
	"lingcard-go/dto/rule"
	"lingcard-go/models/user"
	"lingcard-go/repositories/languageRepository"
	"lingcard-go/repositories/ruleRepository"
)

type RuleService struct {
	ruleRepo *ruleRepository.RuleRepository
	langRepo *languageRepository.LanguageRepository
}

func New(ruleRepo *ruleRepository.RuleRepository, langRepo *languageRepository.LanguageRepository) *RuleService {
	return &RuleService{
		ruleRepo: ruleRepo,
		langRepo: langRepo,
	}
}

func (s *RuleService) All(ctx context.Context) ([]rule.RuleDTO, error) {
	var ruleDTOs = make([]rule.RuleDTO, 0)
	usr := ctx.Value("User").(user.User)
	rules, err := s.ruleRepo.GetRulesByBaseAndTarget(usr.BaseLanguageID, usr.TargetLanguageID)
	if err != nil {
		return nil, err
	}
	for _, r := range rules {
		lang, err2 := s.langRepo.Find(r.LanguageID)
		if err2 != nil {
			return nil, err2
		}
		targetLang, err3 := s.langRepo.Find(r.TargetLanguageID)
		if err3 != nil {
			return nil, err3
		}
		ruleDTOs = append(ruleDTOs, rule.RuleDTO{
			ID:             r.ID,
			Language:       lang.Code,
			TargetLanguage: targetLang.Code,
			Number:         r.Number,
			Title:          r.Title,
			Content:        r.Content,
		})
	}
	return ruleDTOs, err
}
