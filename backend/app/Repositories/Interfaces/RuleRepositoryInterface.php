<?php

namespace App\Repositories\Interfaces;

interface RuleRepositoryInterface
{
    public function getRulesByBaseAndTarget($base, $target);
}
