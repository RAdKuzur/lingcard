package ruleHandler

import (
	"encoding/json"
	"lingcard-go/services/ruleService"
	"net/http"
)

type RuleHandler struct {
	ruleService *ruleService.RuleService
}

func New(ruleSer *ruleService.RuleService) *RuleHandler {
	return &RuleHandler{
		ruleService: ruleSer,
	}
}
func (h *RuleHandler) GetAllRules(w http.ResponseWriter, r *http.Request) {
	ctx := r.Context()
	rules, err := h.ruleService.All(ctx)
	if err != nil {
		w.WriteHeader(http.StatusInternalServerError)
		return
	}
	resp := map[string]interface{}{
		"success": true,
		"data":    rules,
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)
	json.NewEncoder(w).Encode(resp)
}
