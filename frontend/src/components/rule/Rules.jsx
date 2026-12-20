import {useRedirect} from "../../hooks/useRedirect.js";
import {useEffect, useState} from "react";
import {get} from "../../plugins/request.js";
import {apiRoutes} from "../../plugins/apiRoutes.js";
import {innerRoutes} from "../../plugins/routes.js";
import Loading from "../layouts/Loading.jsx";
import ButtonBack from "../layouts/ButtonBack.jsx";
import {getText, lang} from "../../lang/lang.js";
import ArrowDown from "../svg/ArrowDown.jsx";

export default function Rules() {
    const [loading, setLoading] = useState(true)
    const [rules, setRules] = useState([])
    const [openId, setOpenId] = useState(null)
    useEffect(() => {
        const fetchRules = async () => {
            try {
                const response = await get(apiRoutes.rules, {}, {withCredentials: true});
                const data = await response.data;
                setRules(data)
                setLoading(false)

            } catch (error) {
                console.error('Error fetching books:', error);
            }
        };
        fetchRules();
    }, []);
    return (
        <main className="min-h-screen bg-gradient-to-br from-slate-50 to-slate-100 p-6">
            <div className="max-w-5xl mx-auto space-y-8">
                {
                    loading ?
                        <Loading/> :
                        <div>
                            <div className={"flex justify-between items-center mb-3"}>
                                <div className="flex items-center gap-4">
                                    <ButtonBack/>
                                    <h1 className="text-2xl font-bold text-slate-800">{lang.rules.title}</h1>
                                </div>
                                <div className={'flex items-center gap-4 justify-between'}>
                                </div>
                            </div>
                            {rules.length > 0 ? (
                                rules.map((e) => {
                                    const isOpen = openId === e.id
                                    return (
                                        <div key={e.id} className="bg-white shadow rounded-xl mb-4 overflow-hidden">
                                            <div
                                                className="flex justify-between cursor-pointer items-center gap-3 p-3 transition-all"
                                                onClick={() => setOpenId(isOpen ? null : e.id)}
                                            >
                                                <div className="flex gap-2">
                                                    <div className="flex items-center">
                                                    <span className="text-sm font-medium text-slate-700">
                                                        # {e.number}
                                                    </span>
                                                    </div>
                                                    <div className="border-l border-gray-500" />
                                                    <div className="flex items-center">
                                                        <h1 className="text-xl font-bold text-slate-800">{e.title}</h1>
                                                    </div>
                                                </div>
                                                <div className={`transition-transform duration-200 ${isOpen ? 'rotate-180' : ''}`}>
                                                    <ArrowDown />
                                                </div>
                                            </div>
                                            {isOpen && (
                                                <div
                                                    className="px-3 pb-3 pt-1 text-slate-700 border-t border-slate-100 prose prose-slate max-w-none overflow-auto mr-3"
                                                    dangerouslySetInnerHTML={{ __html: e.content }}
                                                />
                                            )}
                                        </div>
                                    )
                                })
                            ) : (
                                <div className="text-center py-12">
                                    <p className="text-slate-500 text-lg">{getText(lang.rules.noRules)}</p>
                                </div>
                            )}
                        </div>
                }
            </div>
        </main>
    );


}