<?php
use Illuminate\Support\Facades\DB;

return new class {
    public const string NAME = 't_0023_kz_ru_basic_rules';
    public const bool TO_TRANSFER = true;
    public function up()
    {
        DB::table('rules')->insert([
            [
                'language_id' => 1,
                'target_language_id' => 2,
                'number' => 1,
                'title' => 'Образование множественного числа существительных',
                'content' => <<<'HTML'
        <p class="mb-3 text-slate-700">Множественное число образуется присоединением суффикса <strong class="font-semibold text-slate-900">-лар/-лер</strong> (после гласных и звонких согласных) или <strong class="font-semibold text-slate-900">-дар/-дер</strong> (после сонорных <em class="italic">л, м, н, ң, р, й</em> и гласных), <strong class="font-semibold text-slate-900">-тар/-тер</strong> (после глухих <em class="italic">п, к, қ, т, с, ф, х, ц, ч, ш, щ</em>).</p>

        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Последний слог</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Суффикс</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Пример</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Перевод</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">твёрдый (а, о, ұ, ы, я, ё)</td><td class="border border-slate-300 px-3 py-2">-лар / -дар / -тар</td><td class="border border-slate-300 px-3 py-2">бала → балалар</td><td class="border border-slate-300 px-3 py-2">ребёнок → дети</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">мягкий (ә, ө, ү, і, е, э, и)</td><td class="border border-slate-300 px-3 py-2">-лер / -дер / -тер</td><td class="border border-slate-300 px-3 py-2">үй → үйлер</td><td class="border border-slate-300 px-3 py-2">дом → дома</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">после глухого</td><td class="border border-slate-300 px-3 py-2">-тар / -тер</td><td class="border border-slate-300 px-3 py-2">кітап → кітаптар</td><td class="border border-slate-300 px-3 py-2">книга → книги</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">после сонорного</td><td class="border border-slate-300 px-3 py-2">-дар / -дер</td><td class="border border-slate-300 px-3 py-2">қала → қалалар</td><td class="border border-slate-300 px-3 py-2">город → города</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Правило выбора:</p>
        <ol class="list-decimal list-inside mb-4 space-y-1 text-slate-700">
            <li>Определите последний слог слова — от него зависит твёрдость/мягкость.</li>
            <li>Посмотрите на последний звук: глухой → <em class="italic">-тар/-тер</em>, сонорный или гласный → <em class="italic">-лар/-лер</em>, звонкий → <em class="italic">-дар/-дер</em>.</li>
        </ol>

        <p class="mb-2 font-semibold text-slate-900">Исключения и частые случаи:</p>
        <ul class="list-disc list-inside space-y-1 text-slate-700">
            <li><em class="italic">адам</em> → <em class="italic">адамдар</em> (сонорный <em class="italic">м</em>)</li>
            <li><em class="italic">жұмыс</em> → <em class="italic">жұмыстар</em> (глухой <em class="italic">с</em>)</li>
            <li><em class="italic">күн</em> → <em class="italic">күндер</em> (сонорный <em class="italic">н</em>, мягкий слог)</li>
        </ul>
        HTML,
            ],
            [
                'language_id' => 1,
                'target_language_id' => 2,
                'number' => 2,
                'title' => 'Принадлежность',
                'content' => <<<'HTML'
        <p class="mb-3 text-slate-700">Принадлежность (изафет) выражается аффиксами, присоединяемыми к существительному. Выбор варианта зависит от лица, числа и гармонии гласных.</p>

        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Лицо</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Твёрдый</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Мягкий</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Пример (кітап)</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">1 ед. (мой)</td><td class="border border-slate-300 px-3 py-2">-ым</td><td class="border border-slate-300 px-3 py-2">-ім</td><td class="border border-slate-300 px-3 py-2">кітабым</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">2 ед. (твой)</td><td class="border border-slate-300 px-3 py-2">-ың</td><td class="border border-slate-300 px-3 py-2">-ің</td><td class="border border-slate-300 px-3 py-2">кітабың</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">3 ед. (его/её)</td><td class="border border-slate-300 px-3 py-2">-ы</td><td class="border border-slate-300 px-3 py-2">-і</td><td class="border border-slate-300 px-3 py-2">кітабы</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">1 мн. (наш)</td><td class="border border-slate-300 px-3 py-2">-ымыз</td><td class="border border-slate-300 px-3 py-2">-іміз</td><td class="border border-slate-300 px-3 py-2">кітабымыз</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">2 мн. (ваш)</td><td class="border border-slate-300 px-3 py-2">-ыңыз</td><td class="border border-slate-300 px-3 py-2">-іңіз</td><td class="border border-slate-300 px-3 py-2">кітабыңыз</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">3 мн. (их)</td><td class="border border-slate-300 px-3 py-2">-лары</td><td class="border border-slate-300 px-3 py-2">-лері</td><td class="border border-slate-300 px-3 py-2">кітаптары</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Особенности:</p>
        <ul class="list-disc list-inside mb-4 space-y-1 text-slate-700">
            <li>После гласного аффикс 3-го лица идёт через <em class="italic">-сы/-сі</em>: <em class="italic">бала</em> → <em class="italic">баласы</em>.</li>
            <li>После глухих <em class="italic">к, қ, п</em> — озвончение: <em class="italic">кітап</em> → <em class="italic">кітабым</em>.</li>
            <li><em class="italic">-лары/-лері</em> используется и для одного обладателя с множеством предметов: <em class="italic">Оның кітаптары</em>.</li>
        </ul>

        <div class="overflow-x-auto">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Слово</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">1 ед.</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">2 ед.</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">3 ед.</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">бала</td><td class="border border-slate-300 px-3 py-2">балам</td><td class="border border-slate-300 px-3 py-2">балаң</td><td class="border border-slate-300 px-3 py-2">баласы</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">үй</td><td class="border border-slate-300 px-3 py-2">үйім</td><td class="border border-slate-300 px-3 py-2">үйің</td><td class="border border-slate-300 px-3 py-2">үйі</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">кітап</td><td class="border border-slate-300 px-3 py-2">кітабым</td><td class="border border-slate-300 px-3 py-2">кітабың</td><td class="border border-slate-300 px-3 py-2">кітабы</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">дос</td><td class="border border-slate-300 px-3 py-2">досым</td><td class="border border-slate-300 px-3 py-2">досың</td><td class="border border-slate-300 px-3 py-2">досы</td></tr>
                </tbody>
            </table>
        </div>
        HTML,
            ],
            [
                'language_id' => 1,
                'target_language_id' => 2,
                'number' => 3,
                'title' => 'Падежи казахского языка',
                'content' => <<<'HTML'
        <p class="mb-3 text-slate-700">В казахском языке шесть падежей. Окончания зависят от последнего звука основы и гармонии гласных.</p>

        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Падеж</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Вопрос</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Твёрдый</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Мягкий</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">После глухого</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Пример</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">Атау</strong> (именительный)</td><td class="border border-slate-300 px-3 py-2">кім? не?</td><td class="border border-slate-300 px-3 py-2">—</td><td class="border border-slate-300 px-3 py-2">—</td><td class="border border-slate-300 px-3 py-2">—</td><td class="border border-slate-300 px-3 py-2">мектеп</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">Ілік</strong> (родительный)</td><td class="border border-slate-300 px-3 py-2">кімнің? ненің?</td><td class="border border-slate-300 px-3 py-2">-ның</td><td class="border border-slate-300 px-3 py-2">-нің</td><td class="border border-slate-300 px-3 py-2">-тың/-тің</td><td class="border border-slate-300 px-3 py-2">мектептің</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">Барыс</strong> (дательный)</td><td class="border border-slate-300 px-3 py-2">кімге? неге?</td><td class="border border-slate-300 px-3 py-2">-ға</td><td class="border border-slate-300 px-3 py-2">-ге</td><td class="border border-slate-300 px-3 py-2">-қа/-ке</td><td class="border border-slate-300 px-3 py-2">мектепке</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">Табыс</strong> (винительный)</td><td class="border border-slate-300 px-3 py-2">кімді? нені?</td><td class="border border-slate-300 px-3 py-2">-ды</td><td class="border border-slate-300 px-3 py-2">-ді</td><td class="border border-slate-300 px-3 py-2">-ты/-ті</td><td class="border border-slate-300 px-3 py-2">мектепті</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">Жатыс</strong> (местный)</td><td class="border border-slate-300 px-3 py-2">кімде? неде?</td><td class="border border-slate-300 px-3 py-2">-да</td><td class="border border-slate-300 px-3 py-2">-де</td><td class="border border-slate-300 px-3 py-2">-та/-те</td><td class="border border-slate-300 px-3 py-2">мектепте</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">Шығыс</strong> (исходный)</td><td class="border border-slate-300 px-3 py-2">кімнен? неден?</td><td class="border border-slate-300 px-3 py-2">-дан</td><td class="border border-slate-300 px-3 py-2">-ден</td><td class="border border-slate-300 px-3 py-2">-тан/-тен</td><td class="border border-slate-300 px-3 py-2">мектептен</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Правила выбора:</p>
        <ul class="list-disc list-inside mb-4 space-y-1 text-slate-700">
            <li><strong class="font-semibold">Гармония гласных:</strong> твёрдый ряд → твёрдые окончания, мягкий → мягкие.</li>
            <li><strong class="font-semibold">Последний согласный:</strong> после глухих — варианты с <em class="italic">т/қ/к</em>, после звонких и сонорных — с <em class="italic">д/ғ/г</em>.</li>
            <li>После <em class="italic">й, у</em> и гласных в родительном/винительном появляется <em class="italic">-н-</em>: <em class="italic">әке</em> → <em class="italic">әкенің</em>.</li>
        </ul>

        <div class="overflow-x-auto">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Слово</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Ілік</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Барыс</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Табыс</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Жатыс</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Шығыс</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">бала</td><td class="border border-slate-300 px-3 py-2">баланың</td><td class="border border-slate-300 px-3 py-2">балаға</td><td class="border border-slate-300 px-3 py-2">баланы</td><td class="border border-slate-300 px-3 py-2">балада</td><td class="border border-slate-300 px-3 py-2">баладан</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">үй</td><td class="border border-slate-300 px-3 py-2">үйдің</td><td class="border border-slate-300 px-3 py-2">үйге</td><td class="border border-slate-300 px-3 py-2">үйді</td><td class="border border-slate-300 px-3 py-2">үйде</td><td class="border border-slate-300 px-3 py-2">үйден</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">кітап</td><td class="border border-slate-300 px-3 py-2">кітаптың</td><td class="border border-slate-300 px-3 py-2">кітапқа</td><td class="border border-slate-300 px-3 py-2">кітапты</td><td class="border border-slate-300 px-3 py-2">кітапта</td><td class="border border-slate-300 px-3 py-2">кітаптан</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">әке</td><td class="border border-slate-300 px-3 py-2">әкенің</td><td class="border border-slate-300 px-3 py-2">әкеге</td><td class="border border-slate-300 px-3 py-2">әкені</td><td class="border border-slate-300 px-3 py-2">әкеде</td><td class="border border-slate-300 px-3 py-2">әкеден</td></tr>
                </tbody>
            </table>
        </div>
        HTML,
            ],
            [
                'language_id' => 1,
                'target_language_id' => 2,
                'number' => 4,
                'title' => 'Времена глагола',
                'content' => <<<'HTML'
        <p class="mb-3 text-slate-700">В казахском языке развитая система времён: настоящее, прошедшее (несколько форм) и будущее (две формы). Выбор зависит от того, как говорящий представляет действие — как факт, процесс, привычку или намерение.</p>

        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Время</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Аффикс</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Значение</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Пример (бар — идти)</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">Настоящее</strong></td><td class="border border-slate-300 px-3 py-2">-а/-е, -й</td><td class="border border-slate-300 px-3 py-2">процесс, привычка</td><td class="border border-slate-300 px-3 py-2">барамын — я иду</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">Настоящее-будущее</strong></td><td class="border border-slate-300 px-3 py-2">-ар/-ер, -р</td><td class="border border-slate-300 px-3 py-2">обычное действие, будущее</td><td class="border border-slate-300 px-3 py-2">барармын — я пойду (обычно)</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">Прошедшее очевидное</strong></td><td class="border border-slate-300 px-3 py-2">-ды/-ді, -ты/-ті</td><td class="border border-slate-300 px-3 py-2">говорящий был свидетелем</td><td class="border border-slate-300 px-3 py-2">бардым — я пошёл (видел сам)</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">Прошедшее неочевидное</strong></td><td class="border border-slate-300 px-3 py-2">-ған/-ген, -қан/-кен</td><td class="border border-slate-300 px-3 py-2">по слухам, не был свидетелем</td><td class="border border-slate-300 px-3 py-2">барғанмын — я, оказывается, пошёл</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">Давнопрошедшее</strong></td><td class="border border-slate-300 px-3 py-2">-ған еді / -ып еді</td><td class="border border-slate-300 px-3 py-2">действие до другого прошедшего</td><td class="border border-slate-300 px-3 py-2">барған едім — я уже ходил</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">Будущее определённое</strong></td><td class="border border-slate-300 px-3 py-2">-а/-е + -мын/-сің и т.д.</td><td class="border border-slate-300 px-3 py-2">намерение, план</td><td class="border border-slate-300 px-3 py-2">барамын — я пойду (точно)</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">Будущее предположительное</strong></td><td class="border border-slate-300 px-3 py-2">-ар/-ер + -мын</td><td class="border border-slate-300 px-3 py-2">вероятность, предположение</td><td class="border border-slate-300 px-3 py-2">барармын — пожалуй, пойду</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Спряжение по лицам (на примере прошедшего очевидного «бар-»):</p>
        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Лицо</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Ед. число</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Мн. число</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">1</td><td class="border border-slate-300 px-3 py-2">бардым</td><td class="border border-slate-300 px-3 py-2">бардық</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">2</td><td class="border border-slate-300 px-3 py-2">бардың</td><td class="border border-slate-300 px-3 py-2">бардыңдар</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">3</td><td class="border border-slate-300 px-3 py-2">барды</td><td class="border border-slate-300 px-3 py-2">барды</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Отрицательные формы:</p>
        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Время</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Утвердительная форма</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Отрицание</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Пример</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">Настоящее</td><td class="border border-slate-300 px-3 py-2">-а/-е + личное окончание</td><td class="border border-slate-300 px-3 py-2">-ма/-ме, -ба/-бе, -па/-пе</td><td class="border border-slate-300 px-3 py-2">бармаймын — я не иду</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Настоящее-будущее</td><td class="border border-slate-300 px-3 py-2">-ар/-ер, -р + личное окончание</td><td class="border border-slate-300 px-3 py-2">-мас/-мес</td><td class="border border-slate-300 px-3 py-2">бармаспын — я (обычно) не хожу</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Прошедшее очевидное</td><td class="border border-slate-300 px-3 py-2">-ды/-ді + личное окончание</td><td class="border border-slate-300 px-3 py-2">-ма/-ме, -ба/-бе, -па/-пе + -ды/-ді</td><td class="border border-slate-300 px-3 py-2">бармадым — я не пошёл</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Прошедшее неочевидное</td><td class="border border-slate-300 px-3 py-2">-ған/-ген + личное окончание</td><td class="border border-slate-300 px-3 py-2">-маған/-меген, -баған/-беген, -паған/-пеген</td><td class="border border-slate-300 px-3 py-2">бармағанмын — я, оказывается, не пошёл</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Давнопрошедшее</td><td class="border border-slate-300 px-3 py-2">-ған еді</td><td class="border border-slate-300 px-3 py-2">-маған еді</td><td class="border border-slate-300 px-3 py-2">бармаған едім — я тогда не ходил</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Будущее определённое</td><td class="border border-slate-300 px-3 py-2">-а/-е + личное окончание</td><td class="border border-slate-300 px-3 py-2">-май/-мей, -бай/-бей, -пай/-пей + личное окончание</td><td class="border border-slate-300 px-3 py-2">бармаймын — я не пойду</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Будущее предположительное</td><td class="border border-slate-300 px-3 py-2">-ар/-ер + личное окончание</td><td class="border border-slate-300 px-3 py-2">-мас/-мес + личное окончание</td><td class="border border-slate-300 px-3 py-2">бармаспын — пожалуй, не пойду</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Отрицание в неличных формах:</p>
        <ul class="list-disc list-inside mb-4 space-y-1 text-slate-700">
            <li><strong class="font-semibold">Причастие:</strong> <em class="italic">барған</em> → <em class="italic">бармаған</em> (не пришедший); <em class="italic">баратын</em> → <em class="italic">бармайтын</em> (обычно не ходящий).</li>
            <li><strong class="font-semibold">Деепричастие:</strong> <em class="italic">барып</em> → <em class="italic">бармай</em> (не идя); <em class="italic">барғанша</em> → <em class="italic">бармағанша</em> (до того, как не пошёл).</li>
            <li><strong class="font-semibold">Инфинитив:</strong> <em class="italic">бару</em> → <em class="italic">бармау</em> (не идти); <em class="italic">бармау керек</em> — не нужно идти.</li>
            <li><strong class="font-semibold">Имя действия:</strong> <em class="italic">баруым</em> → <em class="italic">бармауым</em> (то, что я не иду).</li>
        </ul>

        <p class="mb-2 font-semibold text-slate-900">Выбор -ма/-ме, -ба/-бе, -па/-пе:</p>
        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Последний звук основы</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Вариант</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Пример</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">гласный, сонорный (<em class="italic">л, м, н, ң, р, й</em>)</td><td class="border border-slate-300 px-3 py-2">-ма/-ме</td><td class="border border-slate-300 px-3 py-2">бармадым — я не пошёл; келмедім — я не пришёл</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">звонкий (<em class="italic">б, в, г, д, ж, з</em>)</td><td class="border border-slate-300 px-3 py-2">-ба/-бе</td><td class="border border-slate-300 px-3 py-2">жазбадым — я не писал</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">глухой (<em class="italic">п, к, қ, т, с, ф, х, ц, ч, ш, щ</em>)</td><td class="border border-slate-300 px-3 py-2">-па/-пе</td><td class="border border-slate-300 px-3 py-2">кетпедім — я не ушёл</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Двойное отрицание и частицы:</p>
        <ul class="list-disc list-inside mb-4 space-y-1 text-slate-700">
            <li><strong class="font-semibold">ешкім … -ма</strong> — «никто не»: <em class="italic">Ешкім келмеді</em> — никто не пришёл. Отрицание обязательно, как в русском.</li>
            <li><strong class="font-semibold">ешнәрсе … -ма</strong> — «ничего не»: <em class="italic">Ешнәрсе көрмедім</em> — я ничего не видел.</li>
            <li><strong class="font-semibold">емес</strong> — отрицание именного сказуемого: <em class="italic">Ол мұғалім емес</em> — он не учитель.</li>
            <li><strong class="font-semibold">жоқ</strong> — отрицание наличия: <em class="italic">Менде кітап жоқ</em> — у меня нет книги (ср. <em class="italic">бар</em> — есть).</li>
            <li><strong class="font-semibold">-ма/-ме</strong> в вопросе не путать с вопросительной частицей <em class="italic">ма/ме/ба/бе/па/пе</em>, которая пишется отдельно: <em class="italic">бармадың ба?</em> — «ты не пошёл?».</li>
        </ul>

        <p class="mb-2 font-semibold text-slate-900">Сравнение утверждения и отрицания:</p>
        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Форма</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Утверждение</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Отрицание</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Перевод</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">Настоящее</td><td class="border border-slate-300 px-3 py-2">барамын</td><td class="border border-slate-300 px-3 py-2">бармаймын</td><td class="border border-slate-300 px-3 py-2">иду / не иду</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Прошедшее очевидное</td><td class="border border-slate-300 px-3 py-2">бардым</td><td class="border border-slate-300 px-3 py-2">бармадым</td><td class="border border-slate-300 px-3 py-2">пошёл / не пошёл</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Прошедшее неочевидное</td><td class="border border-slate-300 px-3 py-2">барғанмын</td><td class="border border-slate-300 px-3 py-2">бармағанмын</td><td class="border border-slate-300 px-3 py-2">оказывается, пошёл / не пошёл</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Будущее</td><td class="border border-slate-300 px-3 py-2">барамын</td><td class="border border-slate-300 px-3 py-2">бармаймын</td><td class="border border-slate-300 px-3 py-2">пойду / не пойду</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Важно:</p>
        <ul class="list-disc list-inside space-y-1 text-slate-700">
            <li>Форма <em class="italic">-ған/-ген</em> без личного окончания — причастие: <em class="italic">барған адам</em> — «человек, который пошёл».</li>
            <li>Вопросительная частица <em class="italic">ма/ме/ба/бе/па/пе</em> ставится после сказуемого: <em class="italic">бардың ба?</em> — «ты пошёл?».</li>
        </ul>
        HTML,
            ],
            [
                'language_id' => 1,
                'target_language_id' => 2,
                'number' => 5,
                'title' => 'Местоимения',
                'content' => <<<'HTML'
        <p class="mb-3 text-slate-700">Казахские местоимения делятся на личные, притяжательные, указательные, вопросительные, неопределённые и отрицательные. Личные местоимения склоняются по падежам, притяжательные образуются от личных.</p>

        <p class="mb-2 font-semibold text-slate-900">Личные местоимения:</p>
        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Лицо</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Ед. число</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Мн. число</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">1</td><td class="border border-slate-300 px-3 py-2">мен — я</td><td class="border border-slate-300 px-3 py-2">біз — мы</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">2</td><td class="border border-slate-300 px-3 py-2">сен — ты</td><td class="border border-slate-300 px-3 py-2">сендер — вы</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">2 (вежл.)</td><td class="border border-slate-300 px-3 py-2">сіз — Вы</td><td class="border border-slate-300 px-3 py-2">сіздер — Вы (мн.)</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">3</td><td class="border border-slate-300 px-3 py-2">ол — он/она</td><td class="border border-slate-300 px-3 py-2">олар — они</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Склонение личных местоимений:</p>
        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Падеж</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">мен</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">сен</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">ол</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">біз</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">Атау</td><td class="border border-slate-300 px-3 py-2">мен</td><td class="border border-slate-300 px-3 py-2">сен</td><td class="border border-slate-300 px-3 py-2">ол</td><td class="border border-slate-300 px-3 py-2">біз</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Ілік</td><td class="border border-slate-300 px-3 py-2">менің</td><td class="border border-slate-300 px-3 py-2">сенің</td><td class="border border-slate-300 px-3 py-2">оның</td><td class="border border-slate-300 px-3 py-2">біздің</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Барыс</td><td class="border border-slate-300 px-3 py-2">маған</td><td class="border border-slate-300 px-3 py-2">саған</td><td class="border border-slate-300 px-3 py-2">оған</td><td class="border border-slate-300 px-3 py-2">бізге</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Табыс</td><td class="border border-slate-300 px-3 py-2">мені</td><td class="border border-slate-300 px-3 py-2">сені</td><td class="border border-slate-300 px-3 py-2">оны</td><td class="border border-slate-300 px-3 py-2">бізді</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Жатыс</td><td class="border border-slate-300 px-3 py-2">менде</td><td class="border border-slate-300 px-3 py-2">сенде</td><td class="border border-slate-300 px-3 py-2">онда</td><td class="border border-slate-300 px-3 py-2">бізде</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Шығыс</td><td class="border border-slate-300 px-3 py-2">менен</td><td class="border border-slate-300 px-3 py-2">сенен</td><td class="border border-slate-300 px-3 py-2">одан</td><td class="border border-slate-300 px-3 py-2">бізден</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Другие разряды:</p>
        <div class="overflow-x-auto">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Разряд</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Слова</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Пример</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">Указательные</td><td class="border border-slate-300 px-3 py-2">бұл, сол, ол, мынау, анау</td><td class="border border-slate-300 px-3 py-2">бұл кітап — эта книга</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Вопросительные</td><td class="border border-slate-300 px-3 py-2">кім, не, қай, қандай, неше, қашан</td><td class="border border-slate-300 px-3 py-2">кім келді? — кто пришёл?</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Неопределённые</td><td class="border border-slate-300 px-3 py-2">біреу, бірдеңе, қандай да бір</td><td class="border border-slate-300 px-3 py-2">біреу келді — кто-то пришёл</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Отрицательные</td><td class="border border-slate-300 px-3 py-2">ешкім, ешнәрсе, ешқандай</td><td class="border border-slate-300 px-3 py-2">ешкім келмеді — никто не пришёл</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Притяжательные</td><td class="border border-slate-300 px-3 py-2">менің, сенің, оның…</td><td class="border border-slate-300 px-3 py-2">менің кітабым — моя книга</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mt-4 mb-2 font-semibold text-slate-900">Особенности:</p>
        <ul class="list-disc list-inside space-y-1 text-slate-700">
            <li>Местоимение <em class="italic">ол</em> часто опускается: <em class="italic">Ол келді</em> и <em class="italic">Келді</em> — оба «он пришёл».</li>
            <li>В разговорной речи <em class="italic">мен</em> перед глаголом может менять форму: <em class="italic">мен барамын</em> → <em class="italic">барамын</em> (лицо уже в окончании).</li>
            <li><em class="italic">Сіз</em> — вежливая форма, используется и для одного человека.</li>
        </ul>
        HTML,
            ],
            [
                'language_id' => 1,
                'target_language_id' => 2,
                'number' => 6,
                'title' => 'Модальные слова и частицы',
                'content' => <<<'HTML'
        <p class="mb-3 text-slate-700">Модальные слова выражают отношение говорящего к сообщению: уверенность, вероятность, необходимость, желание, сомнение. В казахском они часто выступают как вводные слова или частицы.</p>

        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Значение</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Слова</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Пример</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">Уверенность</td><td class="border border-slate-300 px-3 py-2">әрине, сөзсіз, әлбетте</td><td class="border border-slate-300 px-3 py-2">Әрине, келемін — Конечно, приду</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Вероятность</td><td class="border border-slate-300 px-3 py-2">мүмкін, бәлкім, ықтимал</td><td class="border border-slate-300 px-3 py-2">Мүмкін, ол келмейді — Возможно, он не придёт</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Необходимость</td><td class="border border-slate-300 px-3 py-2">керек, қажет, тиіс</td><td class="border border-slate-300 px-3 py-2">Маған бару керек — Мне нужно идти</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Желание</td><td class="border border-slate-300 px-3 py-2">қалау, тілек, -са/-се екен</td><td class="border border-slate-300 px-3 py-2">Менің барғым келеді — Мне хочется пойти</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Сомнение</td><td class="border border-slate-300 px-3 py-2">күмән, шүбә, сыңайлы</td><td class="border border-slate-300 px-3 py-2">Ол келген сыңайлы — Похоже, он пришёл</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Оценка</td><td class="border border-slate-300 px-3 py-2">жақсы, жаман, дұрыс</td><td class="border border-slate-300 px-3 py-2">Бұл дұрыс — Это правильно</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Частицы:</p>
        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Частица</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Значение</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Пример</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">ма/ме/ба/бе/па/пе</td><td class="border border-slate-300 px-3 py-2">вопрос</td><td class="border border-slate-300 px-3 py-2">Сен барасың ба? — Ты идёшь?</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">-шы/-ші</td><td class="border border-slate-300 px-3 py-2">смягчение просьбы</td><td class="border border-slate-300 px-3 py-2">Келші! — Ну приди же!</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">ғой</td><td class="border border-slate-300 px-3 py-2">усиление, «ведь»</td><td class="border border-slate-300 px-3 py-2">Ол келеді ғой — Он ведь придёт</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">екен</td><td class="border border-slate-300 px-3 py-2">предположение, «оказывается»</td><td class="border border-slate-300 px-3 py-2">Ол келген екен — Оказывается, он пришёл</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">да/де/та/те</td><td class="border border-slate-300 px-3 py-2">«тоже», «и»</td><td class="border border-slate-300 px-3 py-2">Мен де барамын — Я тоже пойду</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">әлі</td><td class="border border-slate-300 px-3 py-2">«ещё», «до сих пор»</td><td class="border border-slate-300 px-3 py-2">Ол әлі келмеді — Он ещё не пришёл</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Конструкции долженствования:</p>
        <ul class="list-disc list-inside space-y-1 text-slate-700">
            <li><strong class="font-semibold">-у + керек</strong> — «нужно сделать»: <em class="italic">бару керек</em> — нужно идти.</li>
            <li><strong class="font-semibold">-у + тиіс</strong> — «должен»: <em class="italic">бару тиіс</em> — должен идти.</li>
            <li><strong class="font-semibold">-са/-се + екен</strong> — «хорошо бы»: <em class="italic">барса екен</em> — хорошо бы пошёл.</li>
            <li><strong class="font-semibold">-ғым/-гім келеді</strong> — «мне хочется»: <em class="italic">барғым келеді</em> — мне хочется пойти.</li>
        </ul>
        HTML,
            ],
            [
                'language_id' => 1,
                'target_language_id' => 2,
                'number' => 7,
                'title' => 'Послелоги и служебные слова',
                'content' => <<<'HTML'
        <p class="mb-3 text-slate-700">В казахском языке нет предлогов в европейском смысле — их роль выполняют <strong class="font-semibold text-slate-900">послелоги</strong> (слова, стоящие после существительного) и падежные окончания. Послелоги управляют падежами: родительным, дательным, исходным или именительным.</p>

        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Послелог</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Падеж</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Значение</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Пример</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">үшін</strong></td><td class="border border-slate-300 px-3 py-2">род. / им.</td><td class="border border-slate-300 px-3 py-2">для, за</td><td class="border border-slate-300 px-3 py-2">сен үшін — для тебя</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">туралы</strong></td><td class="border border-slate-300 px-3 py-2">им.</td><td class="border border-slate-300 px-3 py-2">о, про</td><td class="border border-slate-300 px-3 py-2">кітап туралы — о книге</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">бұрын</strong></td><td class="border border-slate-300 px-3 py-2">исх.</td><td class="border border-slate-300 px-3 py-2">до, раньше</td><td class="border border-slate-300 px-3 py-2">сағаттан бұрын — до часа</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">кейін</strong></td><td class="border border-slate-300 px-3 py-2">исх.</td><td class="border border-slate-300 px-3 py-2">после, через</td><td class="border border-slate-300 px-3 py-2">сағаттан кейін — через час</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">дейін</strong></td><td class="border border-slate-300 px-3 py-2">дат. / им.</td><td class="border border-slate-300 px-3 py-2">до, вплоть до</td><td class="border border-slate-300 px-3 py-2">үйге дейін — до дома</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">бері</strong></td><td class="border border-slate-300 px-3 py-2">исх.</td><td class="border border-slate-300 px-3 py-2">с, начиная с</td><td class="border border-slate-300 px-3 py-2">таңнан бері — с утра</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">арқылы</strong></td><td class="border border-slate-300 px-3 py-2">им. / род.</td><td class="border border-slate-300 px-3 py-2">через, посредством</td><td class="border border-slate-300 px-3 py-2">достың арқылы — через друга</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">бірге</strong></td><td class="border border-slate-300 px-3 py-2">им. / с</td><td class="border border-slate-300 px-3 py-2">вместе с</td><td class="border border-slate-300 px-3 py-2">сенімен бірге — вместе с тобой</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">сияқты</strong></td><td class="border border-slate-300 px-3 py-2">им.</td><td class="border border-slate-300 px-3 py-2">как, подобно</td><td class="border border-slate-300 px-3 py-2">бала сияқты — как ребёнок</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">қарай</strong></td><td class="border border-slate-300 px-3 py-2">дат.</td><td class="border border-slate-300 px-3 py-2">по направлению к</td><td class="border border-slate-300 px-3 py-2">үйге қарай — к дому</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">бұрын / кейін</strong> (о времени)</td><td class="border border-slate-300 px-3 py-2">им.</td><td class="border border-slate-300 px-3 py-2">до / после</td><td class="border border-slate-300 px-3 py-2">кеш бұрын — до вечера</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2"><strong class="font-semibold">ішінде</strong></td><td class="border border-slate-300 px-3 py-2">род.</td><td class="border border-slate-300 px-3 py-2">внутри, в течение</td><td class="border border-slate-300 px-3 py-2">жыл ішінде — в течение года</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Сравнение с русскими предлогами:</p>
        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Русский предлог</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Казахский способ</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Пример</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">в / на</td><td class="border border-slate-300 px-3 py-2">местный падеж -да/-де/-та/-те</td><td class="border border-slate-300 px-3 py-2">мектепте — в школе</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">из</td><td class="border border-slate-300 px-3 py-2">исходный падеж -дан/-ден/-тан/-тен</td><td class="border border-slate-300 px-3 py-2">мектептен — из школы</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">к</td><td class="border border-slate-300 px-3 py-2">дательный падеж -ға/-ге/-қа/-ке</td><td class="border border-slate-300 px-3 py-2">мектепке — к школе</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">у (кого)</td><td class="border border-slate-300 px-3 py-2">местный падеж</td><td class="border border-slate-300 px-3 py-2">менде бар — у меня есть</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">с (кем)</td><td class="border border-slate-300 px-3 py-2">аффикс -мен/-менен + бірге</td><td class="border border-slate-300 px-3 py-2">достымен — с другом</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Важно:</p>
        <ul class="list-disc list-inside space-y-1 text-slate-700">
            <li>Послелог всегда стоит <strong class="font-semibold">после</strong> слова: <em class="italic">үй туралы</em>, а не <em class="italic">туралы үй</em>.</li>
            <li>Послелог <em class="italic">үшін</em> может принимать аффиксы: <em class="italic">мен үшін</em> — для меня, <em class="italic">оның үшін</em> — за него.</li>
            <li>Аффикс <em class="italic">-мен/-бен/-пен</em> («с» творительный) — не послелог, а падежное окончание: <em class="italic">қаламмен жаздым</em> — писал ручкой.</li>
        </ul>
        HTML,
            ],
            [
                'language_id' => 1,
                'target_language_id' => 2,
                'number' => 8,
                'title' => 'Сложноподчинённые предложения',
                'content' => <<<'HTML'
        <p class="mb-3 text-slate-700">В казахском языке сложноподчинённое предложение строится не через союзы, как в русском, а через <strong class="font-semibold text-slate-900">причастные, деепричастные и условные формы</strong> глагола, которые играют роль придаточных. Союзы (<em class="italic">және, бірақ, себебі, сондықтан</em>) тоже используются, но реже.</p>

        <p class="mb-2 font-semibold text-slate-900">Основные типы придаточных:</p>
        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Тип</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Форма</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Пример</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Перевод</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">Определительное</td><td class="border border-slate-300 px-3 py-2">-ған/-ген + сущ.</td><td class="border border-slate-300 px-3 py-2">Келген адам — мұғалім</td><td class="border border-slate-300 px-3 py-2">Человек, который пришёл, — учитель</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Временное</td><td class="border border-slate-300 px-3 py-2">-ғанда/-генде</td><td class="border border-slate-300 px-3 py-2">Мектепке барғанда, достарымды көрдім</td><td class="border border-slate-300 px-3 py-2">Когда я пошёл в школу, увидел друзей</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Причинное</td><td class="border border-slate-300 px-3 py-2">-ғандықтан / себебі</td><td class="border border-slate-300 px-3 py-2">Жаңбыр жауғандықтан, үйде қалдық</td><td class="border border-slate-300 px-3 py-2">Так как шёл дождь, мы остались дома</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Условное</td><td class="border border-slate-300 px-3 py-2">-са/-се</td><td class="border border-slate-300 px-3 py-2">Уақыт болса, келермін</td><td class="border border-slate-300 px-3 py-2">Если будет время, приду</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Целевое</td><td class="border border-slate-300 px-3 py-2">-у үшін / -уге</td><td class="border border-slate-300 px-3 py-2">Оқу үшін кітапханаға бардым</td><td class="border border-slate-300 px-3 py-2">Я пошёл в библиотеку, чтобы учиться</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Уступительное</td><td class="border border-slate-300 px-3 py-2">-са да/-се де</td><td class="border border-slate-300 px-3 py-2">Шаршасам да, жұмысты бітірдім</td><td class="border border-slate-300 px-3 py-2">Хотя я устал, работу закончил</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">Изъяснительное</td><td class="border border-slate-300 px-3 py-2">-ғанын/-генін</td><td class="border border-slate-300 px-3 py-2">Оның келгенін білдім</td><td class="border border-slate-300 px-3 py-2">Я узнал, что он пришёл</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Союзы и союзные слова:</p>
        <div class="overflow-x-auto mb-4">
            <table class="w-full border-collapse text-sm">
                <thead class="bg-slate-100">
                    <tr>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Союз</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Значение</th>
                        <th class="border border-slate-300 px-3 py-2 text-left font-semibold text-slate-800">Пример</th>
                    </tr>
                </thead>
                <tbody>
                    <tr><td class="border border-slate-300 px-3 py-2">және</td><td class="border border-slate-300 px-3 py-2">и</td><td class="border border-slate-300 px-3 py-2">Мен және сен — я и ты</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">бірақ</td><td class="border border-slate-300 px-3 py-2">но</td><td class="border border-slate-300 px-3 py-2">Келдім, бірақ көрмедім — Пришёл, но не увидел</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">себебі</td><td class="border border-slate-300 px-3 py-2">потому что</td><td class="border border-slate-300 px-3 py-2">Келмеді, себебі ауырып тұр — Не пришёл, потому что болен</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">сондықтан</td><td class="border border-slate-300 px-3 py-2">поэтому</td><td class="border border-slate-300 px-3 py-2">Жаңбыр жауды, сондықтан үйде қалдық — Шёл дождь, поэтому остались дома</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">немесе</td><td class="border border-slate-300 px-3 py-2">или</td><td class="border border-slate-300 px-3 py-2">Шай немесе кофе — чай или кофе</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">өйткені</td><td class="border border-slate-300 px-3 py-2">так как</td><td class="border border-slate-300 px-3 py-2">Келмеді, өйткені ауырды — Не пришёл, так как заболел</td></tr>
                    <tr><td class="border border-slate-300 px-3 py-2">ал</td><td class="border border-slate-300 px-3 py-2">а, же (противопоставление)</td><td class="border border-slate-300 px-3 py-2">Мен бардым, ал ол қалды — Я пошёл, а он остался</td></tr>
                </tbody>
            </table>
        </div>

        <p class="mb-2 font-semibold text-slate-900">Структура предложения:</p>
        <ul class="list-disc list-inside space-y-1 text-slate-700">
            <li>Порядок слов: <strong class="font-semibold">подлежащее → дополнение → сказуемое</strong> (SOV). Сказуемое всегда в конце.</li>
            <li>Придаточное определительное стоит <strong class="font-semibold">перед</strong> определяемым словом: <em class="italic">келген адам</em> — «пришедший человек».</li>
            <li>Придаточное времени/условия может стоять перед главным: <em class="italic">Уақыт болса, келермін</em>.</li>
            <li>Союз <em class="italic">себебі/өйткені</em> стоит после главного предложения: <em class="italic">Келмеді, себебі ауырды</em>.</li>
        </ul>

        <p class="mt-4 mb-2 font-semibold text-slate-900">Пример сложного предложения:</p>
        <div class="rounded-lg bg-slate-50 border border-slate-200 p-4 text-slate-700">
            <p class="mb-2"><em class="italic">Егер сен бүгін келсең, мен саған кітапты беремін, өйткені ол маған ертең керек емес.</em></p>
            <p class="text-sm text-slate-500">Если ты придёшь сегодня, я дам тебе книгу, потому что завтра она мне не нужна.</p>
            <ul class="mt-3 list-disc list-inside text-sm space-y-1">
                <li><strong class="font-semibold">Егер … келсең</strong> — условное придаточное (-са/-се)</li>
                <li><strong class="font-semibold">мен саған кітапты беремін</strong> — главное предложение</li>
                <li><strong class="font-semibold">өйткені … керек емес</strong> — причинное придаточное с союзом</li>
            </ul>
        </div>
        HTML,
            ],
        ]);
    }
};
