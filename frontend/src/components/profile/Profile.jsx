import SelectLanguage from "../layouts/SelectLanguage.jsx";
import { useEffect, useState } from "react";
import ButtonBack from "../layouts/ButtonBack.jsx";
import { logoutAxios } from "../../plugins/auth.js";
import { patch, get, del } from "./../../plugins/request.js";
import { apiRoutes } from "../../plugins/apiRoutes.js";
import { useRedirect } from "../../hooks/useRedirect.js";
import { useAuth } from "../../plugins/AuthContext.jsx";
import { getText, lang } from "../../lang/lang.js";
import Loading from "../layouts/Loading.jsx";

export default function Profile() {
    const { redirectIfAuth } = useRedirect();
    const auth = useAuth();

    const [username, setUsername] = useState('');
    const [isHover1, setHover1] = useState(false);
    const [isHover2, setHover2] = useState(false);
    const [baseLang, setBaseLang] = useState(0);
    const [targetLang, setTargetLang] = useState(0);
    const [noneWords, setNoneWords] = useState(0);
    const [learningWords, setLearningWords] = useState(0);
    const [learnedWords, setLearnedWords] = useState(0);
    const [initialBaseLang, setInitialBaseLang] = useState(0);
    const [initialTargetLang, setInitialTargetLang] = useState(0);
    const [errorMessage, setErrorMessage] = useState('');
    const [successMessage, setSuccessMessage] = useState('');
    const [loading, setLoading] = useState(true);

    function logout() { logoutAxios(auth); }

    const validateChanges = () => {
        if (String(baseLang) === String(targetLang)) { setErrorMessage(getText(lang.profile.error.sameLanguages)); return false; }
        if (baseLang === 0 || targetLang === 0 || baseLang === '0' || targetLang === '0') { setErrorMessage(getText(lang.profile.error.bothLanguages)); return false; }
        if (String(baseLang) === String(initialBaseLang) && String(targetLang) === String(initialTargetLang)) { setErrorMessage(getText(lang.profile.error.notChanged)); return false; }
        return true;
    };

    async function changeProfile() {
        setErrorMessage(''); setSuccessMessage('');
        if (!validateChanges()) { setTimeout(() => setErrorMessage(''), 3000); return; }
        try {
            await patch(apiRoutes.profile, { base_language_id: Number(baseLang), target_language_id: Number(targetLang) }, { withCredentials: true });
            setInitialBaseLang(baseLang); setInitialTargetLang(targetLang);
            setSuccessMessage(getText(lang.profile.success.successChanged));
            setTimeout(() => setSuccessMessage(''), 3000);
        } catch (error) {
            setErrorMessage(getText(lang.profile.error.failedUpdate));
            setTimeout(() => setErrorMessage(''), 3000);
        }
    }

    async function clearProgress() {
        await del(apiRoutes.progress, { withCredentials: true });
        window.location.reload();
    }

    useEffect(() => {
        const fetchProfile = async () => {
            try {
                const response = await get(apiRoutes.profile, {}, { withCredentials: true });
                const data = response.data;
                setUsername(data.username); setTargetLang(data.target_language_id);
                setBaseLang(data.base_language_id); setInitialBaseLang(data.base_language_id);
                setInitialTargetLang(data.target_language_id);
                setNoneWords(data.none_words); setLearningWords(data.learning_words);
                setLearnedWords(data.learned_words); setLoading(false);
            } catch (error) {}
        };
        fetchProfile();
    }, []);

    const isButtonDisabled = () => {
        const hasChanges = String(baseLang) !== String(initialBaseLang) || String(targetLang) !== String(initialTargetLang);
        const isValid = baseLang !== 0 && targetLang !== 0 && String(baseLang) !== String(targetLang);
        return !(hasChanges && isValid);
    };

    const total = learnedWords + learningWords + noneWords;
    const pct = (n) => total ? ((n / total) * 100).toFixed(2) : '0.00';

    return (
        <main className="min-h-screen bg-gradient-to-br from-slate-50 to-slate-100 p-4 sm:p-6 lg:p-10 flex justify-center">
            <div className="w-full max-w-5xl">
                {loading ? <Loading /> : (
                    <>
                        <header className="flex items-center gap-4 mb-8">
                            <ButtonBack />
                            <div>
                                <p className="text-xs font-semibold uppercase tracking-wider text-emerald-700 ">
                                    {getText(lang.profile.profileLabel)}
                                </p>
                                <h1 className="text-3xl font-extrabold text-stone-800 tracking-tight">{username}</h1>
                            </div>
                        </header>
                        <div className="grid grid-cols-1 lg:grid-cols-6 gap-4">
                            <section className="lg:col-span-4 rounded-3xl bg-white border border-stone-200/80 shadow-[0_2px_0_0_rgba(0,0,0,0.03)] p-6 sm:p-8">
                                <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
                                    <div className="rounded-2xl bg-amber-50/60 border border-amber-100 p-4">
                                        <label className="text-xs font-bold text-amber-700/80 uppercase tracking-wider block mb-2">
                                            {getText(lang.profile.baseLang)}
                                        </label>
                                        <SelectLanguage setLang={setBaseLang} value={baseLang}
                                                        onChange={() => { setErrorMessage(''); setSuccessMessage(''); }}
                                                        exceptId={targetLang} />
                                    </div>
                                    <div className="rounded-2xl bg-sky-50/60 border border-sky-100 p-4">
                                        <label className="text-xs font-bold text-sky-700/80 uppercase tracking-wider block mb-2">
                                            {getText(lang.profile.targetLang)}
                                        </label>
                                        <SelectLanguage setLang={setTargetLang} value={targetLang}
                                                        onChange={() => { setErrorMessage(''); setSuccessMessage(''); }}
                                                        exceptId={baseLang} />
                                    </div>
                                </div>

                                {errorMessage && (
                                    <div className="mt-4 rounded-2xl bg-rose-50 border border-rose-200 px-4 py-3 text-sm text-rose-700 font-medium">
                                        {errorMessage}
                                    </div>
                                )}
                                {successMessage && (
                                    <div className="mt-4 rounded-2xl bg-emerald-50 border border-emerald-200 px-4 py-3 text-sm text-emerald-700 font-medium">
                                        {successMessage}
                                    </div>
                                )}

                                <button onClick={changeProfile} disabled={isButtonDisabled()}
                                        className="cursor-pointer mt-5 w-full rounded-2xl bg-stone-900 px-6 py-3 font-bold text-white
                                        transition hover:bg-stone-700 disabled:opacity-30 disabled:cursor-not-allowed">
                                    {getText(lang.profile.buttonChange)}
                                </button>
                            </section>

                            <section className="lg:col-span-2 rounded-3xl bg-emerald-500 text-white p-6 sm:p-8 flex flex-col justify-between">
                                <p className="text-xs font-bold uppercase tracking-wider text-emerald-100/90">
                                    {getText(lang.profile.alreadyLearned)}
                                </p>
                                <div>
                                    <div className="text-5xl font-black tabular-nums leading-none">{learnedWords}</div>
                                    <p className="mt-1 text-sm text-emerald-100/80">{pct(learnedWords)}%</p>
                                </div>
                            </section>

                            <section className="lg:col-span-3 rounded-3xl bg-white border border-stone-200/80 p-6 sm:p-8">
                                <p className="text-xs font-bold uppercase tracking-wider text-sky-600">
                                    {getText(lang.profile.learning)}
                                </p>
                                <div className="mt-3 flex items-end justify-between">
                                    <span className="text-4xl font-black text-stone-800 tabular-nums">{learningWords}</span>
                                    <span className="text-sm font-semibold text-stone-400">{pct(learningWords)}%</span>
                                </div>
                                <div className="mt-4 h-2 rounded-full bg-sky-100 overflow-hidden">
                                    <div className="h-full rounded-full bg-sky-500" style={{ width: `${pct(learningWords)}%` }} />
                                </div>
                            </section>

                            <section className="lg:col-span-3 rounded-3xl bg-white border border-stone-200/80 p-6 sm:p-8">
                                <p className="text-xs font-bold uppercase tracking-wider text-rose-600">
                                    {getText(lang.profile.noLearning)}
                                </p>
                                <div className="mt-3 flex items-end justify-between">
                                    <span className="text-4xl font-black text-stone-800 tabular-nums">{noneWords}</span>
                                    <span className="text-sm font-semibold text-stone-400">{pct(noneWords)}%</span>
                                </div>
                                <div className="mt-4 h-2 rounded-full bg-rose-100 overflow-hidden">
                                    <div className="h-full rounded-full bg-rose-500" style={{ width: `${pct(noneWords)}%` }} />
                                </div>
                            </section>
                        </div>

                        <section className="mt-4 grid grid-cols-1 sm:grid-cols-2 gap-4">
                            <button
                                onMouseEnter={() => setHover1(true)} onMouseLeave={() => setHover1(false)}
                                onClick={logout}
                                className={`rounded-2xl border-2 px-6 py-3 font-bold transition cursor-pointer ${
                                    isHover1
                                        ? 'border-stone-900 bg-stone-900 text-white'
                                        : 'border-stone-300 bg-white text-stone-700'
                                }`}>
                                {getText(lang.profile.signOut)}
                            </button>
                            <button
                                onMouseEnter={() => setHover2(true)} onMouseLeave={() => setHover2(false)}
                                onClick={clearProgress}
                                className={`rounded-2xl px-6 py-3 font-bold transition cursor-pointer ${
                                    isHover2 ? 'bg-rose-700 text-white' : 'bg-rose-500 text-white'
                                }`}>
                                {getText(lang.profile.clearProgress)}
                            </button>
                        </section>
                    </>
                )}
            </div>
        </main>
    );
}