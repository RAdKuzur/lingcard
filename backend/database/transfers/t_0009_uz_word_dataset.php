<?php
use Illuminate\Support\Facades\DB;

return new class {
    public const string NAME = 't_0009_uz_word_dataset';
    public const bool TO_TRANSFER = true;
    public function up() {
        DB::table('languages')->where(['code' => 'uz'])->update(['is_active' => true]);

        $availableCodes = [
            'ru' => ['uz'],
            'uz' => ['ru'],
        ];

        foreach ($availableCodes as $code => $languages) {
            $baseLanguage = DB::table('languages')->where('code', $code)->first();
            foreach ($languages as $language) {
                $targetLanguage = DB::table('languages')->where('code', $language)->first();
                DB::table('available_languages')->insert([
                    'base_language_id' =>  $baseLanguage->id,
                    'target_language_id' => $targetLanguage->id
                ]);
            }
        }

        Artisan::call("app:transform-jsonl-data-command --base=uz --target=ru");
        Artisan::call("app:transform-jsonl-data-command --base=ru --target=uz");
    }
};
