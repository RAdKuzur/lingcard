<?php
use Illuminate\Support\Facades\DB;

return new class {
    public const string NAME = 't_0021_cs_id_nl_sk_sl_sw_word_dataset';
    public const bool TO_TRANSFER = true;
    public function up()
    {
        DB::table('languages')->where(['code' => 'cs'])->update(['is_active' => true]);
        DB::table('languages')->where(['code' => 'id'])->update(['is_active' => true]);
        DB::table('languages')->where(['code' => 'nl'])->update(['is_active' => true]);
        DB::table('languages')->where(['code' => 'sk'])->update(['is_active' => true]);
        DB::table('languages')->insert(['name' => 'Kiswahili', 'code' => 'sw', 'is_active' => true]);
        DB::table('languages')->insert(['name' => 'Slovenščina', 'code' => 'sl', 'is_active' => true]);
        $availableCodes = [
            'ru' => ['cs', 'id', 'nl', 'sk', 'sw', 'sl'],
            'cs' => ['ru'],
            'id' => ['ru'],
            'nl' => ['ru'],
            'sk' => ['ru'],
            'sw' => ['ru'],
            'sl' => ['ru']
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
