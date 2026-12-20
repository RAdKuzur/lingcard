<?php

namespace App\Http\Controllers;

use App\Services\RuleService;
use Illuminate\Http\Request;

class RuleController extends Controller
{
    private RuleService $ruleService;
    public function __construct(
        RuleService $ruleService
    )
    {
        $this->ruleService = $ruleService;
    }

    public function all() {
        $rules = $this->ruleService->all();
        return response()->json([
            'success' => true,
            'data' => $rules
        ]);
    }
}
