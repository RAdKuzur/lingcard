import { useEffect, useState } from "react";
import Word from "../layouts/Word.jsx";
import ButtonBack from "../layouts/ButtonBack.jsx";
import { get } from "../../plugins/request.js";
import { apiRoutes } from "../../plugins/apiRoutes.js";
import { getText, lang } from "../../lang/lang.js";
import Loading from "../layouts/Loading.jsx";

export default function Progress() {
    const [isLoading, setLoading] = useState(false);
    const [activeTab, setActiveTab] = useState(1);
    const [page, setPage] = useState(1);
    const [limit] = useState(10);
    const [words, setWords] = useState([]);
    const [amountWords, setAmountWords] = useState(1);
    const [search, setSearch] = useState("");

    useEffect(() => { handleTabClick(1); }, []);

    function handleTabClick(tabId) {
        setActiveTab(tabId);
        setPage(1);
        handleProgress(tabId, 1, limit, search);
    }

    function nextPage() {
        if (page !== totalPages()) {
            const newPage = page + 1;
            setPage(newPage);
            handleProgress(activeTab, newPage, limit, search);
        }
    }

    function prevPage() {
        if (page > 1) {
            const newPage = page - 1;
            setPage(newPage);
            handleProgress(activeTab, newPage, limit, search);
        }
    }

    async function handleProgress(status, page = 1, limit = 10, value = "") {
        setLoading(true);
        let url = `${apiRoutes.progress}/${status}?page=${page}&limit=${limit}`;
        if (value) {
            url = url + "&search=" + value;
        }
        setPage(page);
        const response = await get(url, null, { withCredentials: true });
        const data = await response.data;
        setAmountWords(await response.amountWords);
        setWords(data);
        setSearch(value);
        setLoading(false);
    }

    function totalPages() {
        return Math.floor((amountWords + limit - 1) / limit);
    }

    const tabs = [
        { id: 1, label: getText(lang.progress.newWords), color: "red", onClick: () => handleTabClick(1) },
        { id: 2, label: getText(lang.progress.learningWords), color: "blue", onClick: () => handleTabClick(2) },
        { id: 3, label: getText(lang.progress.learnedWords), color: "green", onClick: () => handleTabClick(3) },
    ];

    const tabAccent = {
        red: { text: "text-red-600", bar: "bg-red-500", ring: "focus-visible:ring-red-400" },
        blue: { text: "text-blue-600", bar: "bg-blue-500", ring: "focus-visible:ring-blue-400" },
        green: { text: "text-emerald-600", bar: "bg-emerald-500", ring: "focus-visible:ring-emerald-400" },
    };

    const totalPagesCount = totalPages();
    const pages = Array.from({ length: totalPagesCount }, (_, i) => i + 1);

    return (
        <main className="min-h-screen bg-slate-50 p-4 sm:p-6">
            <div className="max-w-5xl mx-auto space-y-5">
                <div className="flex items-center gap-3">
                    <ButtonBack />
                    <h1 className="text-2xl font-bold tracking-tight text-slate-800">
                        {getText(lang.progress.progressLabel)}
                    </h1>
                </div>

                <div className="border-b border-slate-200">
                    <nav className="flex gap-1 sm:gap-6">
                        {tabs.map((tab) => {
                            const isActive = activeTab === tab.id;
                            const accent = tabAccent[tab.color];
                            return (
                                <button
                                    key={tab.id}
                                    onClick={tab.onClick}
                                    className={`relative px-1 py-3 text-sm font-medium whitespace-nowrap transition-colors duration-200
                                        ${isActive ? accent.text : "text-slate-500 hover:text-slate-800"}
                                        focus:outline-none focus-visible:ring-2 focus-visible:ring-offset-2 rounded-t ${accent.ring}`}
                                >
                                    {tab.label}
                                    <span
                                        className={`absolute inset-x-0 -bottom-px h-0.5 rounded-full transition-all duration-200
                                            ${isActive ? accent.bar : "bg-transparent"}`}
                                    />
                                </button>
                            );
                        })}
                    </nav>
                </div>

                <div className="bg-white rounded-2xl border border-slate-200 shadow-sm overflow-hidden">
                    <div className="flex flex-wrap items-center justify-between gap-3 px-5 py-4 border-b border-slate-100">
                        <h2 className="text-sm font-medium text-slate-500">
                            {getText(lang.progress.words)}
                            <span className="ml-1.5 inline-flex items-center justify-center min-w-[22px] h-5 px-1.5 rounded-full bg-slate-100 text-xs font-semibold text-slate-600">
                                {words.length > 0 ? amountWords : 0}
                            </span>
                        </h2>

                        <div className="relative w-full sm:w-64">
                            <svg
                                className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-slate-400 pointer-events-none"
                                fill="none" viewBox="0 0 24 24" stroke="currentColor" strokeWidth={2}
                            >
                                <path strokeLinecap="round" strokeLinejoin="round" d="M21 21l-4.35-4.35M11 19a8 8 0 100-16 8 8 0 000 16z" />
                            </svg>
                            <input
                                type="text"
                                defaultValue={search}
                                className="w-full pl-9 pr-8 py-2 text-sm bg-slate-50 border border-slate-200 rounded-lg
                                    placeholder:text-slate-400 text-slate-700
                                    focus:outline-none focus:bg-white focus:ring-2 focus:ring-orange-500/40 focus:border-orange-400
                                    transition-all duration-200"
                                onInput={(e) => handleProgress(activeTab, page, limit, e.target.value)}
                            />
                            {search && (
                                <button
                                    onClick={() => handleProgress(activeTab, page, limit, "")}
                                    className="absolute right-2 top-1/2 -translate-y-1/2 w-5 h-5 flex items-center justify-center
                                        rounded-full text-slate-400 hover:text-slate-600 hover:bg-slate-100 transition-colors"
                                >
                                    <svg className="w-3.5 h-3.5" fill="none" viewBox="0 0 24 24" stroke="currentColor" strokeWidth={2}>
                                        <path strokeLinecap="round" strokeLinejoin="round" d="M6 18L18 6M6 6l12 12" />
                                    </svg>
                                </button>
                            )}
                        </div>
                    </div>

                    {isLoading ? (
                        <div className="py-12">
                            <Loading />
                        </div>
                    ) : words.length > 0 ? (
                        <div className="max-h-[50vh] overflow-y-auto divide-y divide-slate-100">
                            {words.map((e) => (
                                <Word
                                    key={e.id}
                                    word={e.text}
                                    translation={e.translation}
                                    level={e.level}
                                    repeat={activeTab === 2 ? e.repeat_count : null}
                                    progressId={e.id}
                                    activeTab={activeTab}
                                    transcription={e.transcription}
                                />
                            ))}
                        </div>
                    ) : (
                        <div className="flex flex-col items-center justify-center py-16 text-slate-400">
                            <svg className="w-10 h-10 mb-3 text-slate-300" fill="none" viewBox="0 0 24 24" stroke="currentColor" strokeWidth={1.5}>
                                <path strokeLinecap="round" strokeLinejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m0 12.75h7.5m-7.5 3H12M10.5 2.25H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z" />
                            </svg>
                            <p className="text-base">{getText(lang.progress.noWords)}</p>
                        </div>
                    )}

                    {words.length > 0 && (
                        <div className="flex items-center justify-between gap-3 px-5 py-3 border-t border-slate-100 bg-slate-50/50">
                            <button
                                onClick={prevPage}
                                disabled={page === 1}
                                className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-sm font-medium
                                    text-slate-600 hover:bg-white hover:text-slate-900 border border-slate-200
                                    transition-all duration-200 disabled:opacity-40 disabled:cursor-not-allowed disabled:hover:bg-transparent"
                            >
                                <svg className="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" strokeWidth={2}>
                                    <path strokeLinecap="round" strokeLinejoin="round" d="M15 19l-7-7 7-7" />
                                </svg>
                                {getText(lang.progress.prev)}
                            </button>

                            <div className="flex items-center gap-1">
                                {pages.length <= 7 ? (
                                    pages.map((p) => (
                                        <button
                                            key={p}
                                            onClick={() => handleProgress(activeTab, p, limit, search)}
                                            className={`w-8 h-8 rounded-lg text-sm font-medium transition-all duration-200
                                                ${p === page
                                                ? "bg-slate-900 text-white shadow-sm"
                                                : "text-slate-600 hover:bg-white hover:text-slate-900 border border-transparent hover:border-slate-200"
                                            }`}
                                        >
                                            {p}
                                        </button>
                                    ))
                                ) : (
                                    <span className="text-sm text-slate-500 font-medium px-2">
                                        {page} / {totalPagesCount}
                                    </span>
                                )}
                            </div>

                            <button
                                onClick={nextPage}
                                disabled={page === totalPagesCount}
                                className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-sm font-medium
                                    text-slate-600 hover:bg-white hover:text-slate-900 border border-slate-200
                                    transition-all duration-200 disabled:opacity-40 disabled:cursor-not-allowed disabled:hover:bg-transparent"
                            >
                                {getText(lang.progress.next)}
                                <svg className="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" strokeWidth={2}>
                                    <path strokeLinecap="round" strokeLinejoin="round" d="M9 5l7 7-7 7" />
                                </svg>
                            </button>
                        </div>
                    )}
                </div>
            </div>
        </main>
    );
}