<?php
use Illuminate\Support\Facades\DB;

return new class {
    public const string NAME = 't_0020_balkan_word_dataset';
    public const bool TO_TRANSFER = true;
    public function up()
    {
        DB::table('languages')->where(['code' => 'bs'])->update(['is_active' => true]);
        DB::table('languages')->where(['code' => 'hr'])->update(['is_active' => true]);
        DB::table('languages')->where(['code' => 'mk'])->update(['is_active' => true]);
        DB::table('languages')->where(['code' => 'ro'])->update(['is_active' => true]);
        DB::table('languages')->where(['code' => 'sq'])->update(['is_active' => true]);
        DB::table('languages')->insert(['name' => 'Български', 'code' => 'bg', 'is_active' => true]);

        $availableCodes = [
            'ru' => ['bs', 'hr', 'mk', 'ro', 'sq', 'bg'],
            'bs' => ['ru'],
            'hr' => ['ru'],
            'mk' => ['ru'],
            'ro' => ['ru'],
            'sq' => ['ru'],
            'bg' => ['ru']
        ];

        foreach ($availableCodes as $code => $languages) {
            $baseLanguage = DB::table('languages')->where('code', $code)->first();

            foreach ($languages as $language) {
                $targetLanguage = DB::table('languages')->where('code', $language)->first();

                DB::table('available_languages')->insert([
                    'base_language_id' => $baseLanguage->id,
                    'target_language_id' => $targetLanguage->id
                ]);
            }
        }

        foreach ($availableCodes as $code => $languages) {
            foreach ($languages as $language) {
                Artisan::call("app:transform-jsonl-data-command --base={$code} --target={$language}");
            }
        }
    }
};
