<?php

namespace App\Repositories;

use App\Models\Rule;
use App\Repositories\Interfaces\RuleRepositoryInterface;

class RuleRepository implements RuleRepositoryInterface
{
    public function getRulesByBaseAndTarget($base, $target) {
        return Rule::where([
            'language_id' => $base,
            'target_language_id' => $target,
        ])->orderBy('number', 'asc')->get();
    }
}
