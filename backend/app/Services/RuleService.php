<?php

namespace App\Services;

use App\DTO\RuleDTO;
use App\Helpers\AuthHelper;
use App\Repositories\Interfaces\RuleRepositoryInterface;

class RuleService
{
    private RuleRepositoryInterface $ruleRepository;
    public function __construct(
        RuleRepositoryInterface $ruleRepository,
    )
    {
        $this->ruleRepository = $ruleRepository;
    }

    public function all() : array {
        $rulesDTO = [];
        $user = AuthHelper::user();
        $rules = $this->ruleRepository->getRulesByBaseAndTarget($user->base_language_id, $user->target_language_id);
        foreach ($rules as $rule) {
            $rulesDTO[] = new RuleDTO(
                id: $rule->id,
                language: $rule->language->code,
                targetLanguage: $rule->targetLanguage->code,
                number: $rule->number,
                title: $rule->title,
                content: $rule->content
            );
        }
        return $rulesDTO;
    }
}
