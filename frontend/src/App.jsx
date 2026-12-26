import {useEffect, useState} from 'react'
import './App.css'
import Navbar from "./components/layouts/Navbar.jsx";
import Footer from "./components/layouts/Footer.jsx";
import Login from "./components/auth/Login.jsx";
import {Route, Routes, Navigate} from "react-router-dom";
import News from "./components/home/News.jsx";
import {innerRoutes} from "./plugins/routes.js";
import Training from "./components/training/Training.jsx";
import Dictionary from "./components/dictionary/Dictionary.jsx";
import Progress from "./components/progress/Progress.jsx";
import Profile from "./components/profile/Profile.jsx";
import About from "./components/about/About.jsx";
import ProtectedRoute from "./components/layouts/ProtectedRoute.jsx";
import Register from "./components/auth/Register.jsx";
import UnprotectedRoute from "./components/layouts/UnprotectedRoute.jsx";
import echo from "./plugins/echo.js";
import {useAuth} from "./plugins/AuthContext.jsx";
import Article from "./components/article/Article.jsx";
import Vote from "./components/vote/Vote.jsx";
import VotePage from "./components/vote/VotePage.jsx";
import CreateArticle from "./components/article/CreateArticle.jsx";
import Support from "./components/support/Support.jsx";
import Home from "./components/home/Home.jsx";
import Knowledge from "./components/knowledge/Knowledge.jsx";
import CatalogBook from "./components/book/CatalogBook.jsx";
import Book from "./components/book/Book.jsx";
import Chapter from "./components/book/Chapter.jsx";
import Rules from "./components/rule/Rules.jsx";
function App() {
    const auth = useAuth()
    const username = auth.user?.username;
    const [notification, setNotification] = useState(null);
    useEffect(() => {
        const conn = new WebSocket("wss://" + import.meta.env.VITE_REVERB_HOST + ":" + import.meta.env.VITE_REVERB_PORT + "/ws");
        conn.onopen = function () {
            console.log("ws connected!");
        };
        conn.onclose = function () {
            console.log("ws connection closed!");
        };
        conn.onmessage = function (evt) {
            const messages = evt.data;
            setNotification(messages);
            setTimeout(() => {
                setNotification(null);
            }, 5000);
        };
        return () => {
            conn.close();
        };
    }, []);

    return (
        <div className="flex flex-col min-h-screen">
            <Navbar/>
            <Routes>
                <Route path={innerRoutes.home} element={
                    <Home/>
                }/>
                <Route path={innerRoutes.register} element={
                    <UnprotectedRoute>
                        <Register/>
                    </UnprotectedRoute>
                }/>
                <Route path={innerRoutes.login} element={
                    <UnprotectedRoute>
                        <Login/>
                    </UnprotectedRoute>
                }/>
                <Route path={innerRoutes.all} element={<Navigate to={innerRoutes.home} replace />} />
                <Route path={innerRoutes.news} element={
                    <News/>
                }/>
                <Route path={innerRoutes.articlePath} element={
                    <ProtectedRoute>
                        <Article/>
                    </ProtectedRoute>
                }/>
                {/*<Route path={innerRoutes.article} element={*/}
                {/*    <ProtectedRoute>*/}
                {/*        <CreateArticle/>*/}
                {/*    </ProtectedRoute>*/}
                {/*}/>*/}
                <Route path={innerRoutes.training} element={
                    <ProtectedRoute>
                        <Training/>
                    </ProtectedRoute>
                }/>
                <Route path={innerRoutes.progress} element={
                    <ProtectedRoute>
                        <Progress/>
                    </ProtectedRoute>
                }/>
                <Route path={innerRoutes.rules} element={
                    <ProtectedRoute>
                        <Rules/>
                    </ProtectedRoute>
                }/>
                {/*<Route path={innerRoutes.dictionary} element={*/}
                {/*    <ProtectedRoute>*/}
                {/*        <Dictionary/>*/}
                {/*    </ProtectedRoute>*/}
                {/*}/>*/}
                {/*<Route path={innerRoutes.knowledge} element={*/}
                {/*    <Knowledge/>*/}
                {/*}/>*/}
                <Route path={innerRoutes.profile} element={
                    <ProtectedRoute>
                        <Profile/>
                    </ProtectedRoute>
                }/>
                {/*<Route path={innerRoutes.votes} element={*/}
                {/*    <ProtectedRoute>*/}
                {/*        <Vote/>*/}
                {/*    </ProtectedRoute>*/}
                {/*}/>*/}
                {/*<Route path={innerRoutes.votesPath} element={*/}
                {/*    <ProtectedRoute>*/}
                {/*        <VotePage/>*/}
                {/*    </ProtectedRoute>*/}
                {/*}/>*/}
                <Route path={innerRoutes.books} element={
                    <CatalogBook/>
                }/>
                <Route path={innerRoutes.bookPath} element={
                    <Book/>
                }/>
                <Route path={innerRoutes.chapterPath} element={
                    <Chapter/>
                }/>
                <Route path={innerRoutes.about} element={
                    <About/>
                }/>
                {/*<Route path={innerRoutes.support} element={*/}
                {/*    <Support/>*/}
                {/*}/>*/}
            </Routes>
            {notification && (
                <div className="fixed bottom-5 right-5 bg-green-600 text-white px-4 py-3 rounded-lg shadow-lg">
                    {notification}
                </div>
            )}
            <Footer/>
        </div>
    )
}

export default App