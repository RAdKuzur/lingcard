import { del } from "../../plugins/request.js";
import { apiClearWordProgress } from "../../plugins/apiRoutes.js";
import { useState } from "react";
import { getText, lang } from "../../lang/lang.js";
import Bin from "../svg/Bin.jsx";

export default function Word({
                                 word,
                                 translation,
                                 level = null,
                                 repeat = null,
                                 progressId = null,
                                 activeTab = 1,
                                 transcription = "",
                             }) {
    const [isHidden, setHidden] = useState(false);
    const [isDeleting, setDeleting] = useState(false);

    async function handleProgress(id) {
        setDeleting(true);
        await del(apiClearWordProgress(id), null, { withCredentials: true });
        setHidden(true);
    }

    function setLevelColor(level) {
        switch (level) {
            case "Начальный": return "bg-green-500";
            case "Базовый": return "bg-lime-500";
            case "Средний": return "bg-yellow-500";
            case "Выше среднего": return "bg-orange-500";
            case "Продвинутый": return "bg-red-400";
            case "Профессиональный": return "bg-red-600";
            default: return "bg-gray-400";
        }
    }

    return (
        <div
            className={`group flex items-center gap-4 px-5 py-3
                hover:bg-slate-50/80 transition-colors duration-150
                ${isHidden ? "hidden" : ""}`}
        >
            <div className="flex-1 min-w-0 grid grid-cols-1 sm:grid-cols-[minmax(0,1fr)_minmax(0,1.2fr)] gap-x-4 gap-y-0.5 items-baseline">
                <div className="flex items-baseline gap-2 min-w-0">
                    <span className="font-semibold text-slate-800 truncate">{word}</span>
                    {transcription && (
                        <span className="text-xs text-slate-400 font-normal truncate shrink-0">
                            [{transcription}]
                        </span>
                    )}
                </div>
                <span className="text-sm text-slate-500 truncate">{translation}</span>
            </div>

            <div className="flex items-center gap-2 flex-shrink-0">
                {level !== null && (
                    <span className="inline-flex items-center gap-1.5 h-7 px-2.5 rounded-full bg-slate-50 border border-slate-200 text-xs font-medium text-slate-600">
                        <span className={`w-2 h-2 rounded-full ${setLevelColor(level)}`} />
                        {repeat !== null && (
                            <span className="ml-0.5 inline-flex items-center justify-center min-w-[18px] h-[18px] px-1 rounded-full bg-slate-800 text-[10px] font-bold text-white">
                                {repeat}
                            </span>
                        )}
                    </span>
                )}
            </div>

            <div className={`flex items-center flex-shrink-0 ${activeTab !== 1 && progressId ? "" : "hidden"}`}>
                <button
                    onClick={() => handleProgress(progressId)}
                    disabled={isDeleting}
                    className="flex items-center justify-center w-8 h-8 rounded-lg text-slate-400
                        opacity-0 group-hover:opacity-100 focus:opacity-100
                        hover:text-red-600 hover:bg-red-50
                        active:scale-90 transition-all duration-150
                        disabled:opacity-40 disabled:cursor-wait"
                >
                    <Bin/>
                </button>
            </div>
        </div>
    );
}