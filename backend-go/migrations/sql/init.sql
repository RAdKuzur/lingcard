--
-- PostgreSQL database dump
--

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 18.0

-- Started on 2026-12-24 12:57:32

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 263 (class 1259 OID 16722)
-- Name: authors; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.authors (
                                id bigint NOT NULL,
                                name character varying(255) NOT NULL,
                                created_at timestamp(0) without time zone,
                                updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.authors ALTER COLUMN id SET (pg_attver=27617784);
ALTER TABLE ONLY public.authors ALTER COLUMN name SET (pg_attver=27617784);
ALTER TABLE ONLY public.authors ALTER COLUMN created_at SET (pg_attver=27617784);
ALTER TABLE ONLY public.authors ALTER COLUMN updated_at SET (pg_attver=27617784);


ALTER TABLE public.authors OWNER TO admin;

--
-- TOC entry 262 (class 1259 OID 16721)
-- Name: authors_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.authors_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.authors_id_seq OWNER TO admin;

--
-- TOC entry 3703 (class 0 OID 0)
-- Dependencies: 262
-- Name: authors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.authors_id_seq OWNED BY public.authors.id;


--
-- TOC entry 249 (class 1259 OID 16597)
-- Name: available_languages; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.available_languages (
                                            id bigint NOT NULL,
                                            base_language_id bigint NOT NULL,
                                            target_language_id bigint NOT NULL,
                                            created_at timestamp(0) without time zone,
                                            updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.available_languages ALTER COLUMN id SET (pg_attver=27388504);
ALTER TABLE ONLY public.available_languages ALTER COLUMN base_language_id SET (pg_attver=27388504);
ALTER TABLE ONLY public.available_languages ALTER COLUMN target_language_id SET (pg_attver=27388504);
ALTER TABLE ONLY public.available_languages ALTER COLUMN created_at SET (pg_attver=27388504);
ALTER TABLE ONLY public.available_languages ALTER COLUMN updated_at SET (pg_attver=27388504);


ALTER TABLE public.available_languages OWNER TO admin;

--
-- TOC entry 248 (class 1259 OID 16596)
-- Name: available_languages_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.available_languages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.available_languages_id_seq OWNER TO admin;

--
-- TOC entry 3704 (class 0 OID 0)
-- Dependencies: 248
-- Name: available_languages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.available_languages_id_seq OWNED BY public.available_languages.id;


--
-- TOC entry 265 (class 1259 OID 16729)
-- Name: books; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.books (
                              id bigint NOT NULL,
                              title character varying(255) NOT NULL,
                              year integer,
                              author_id bigint NOT NULL,
                              language_id bigint NOT NULL,
                              created_at timestamp(0) without time zone,
                              updated_at timestamp(0) without time zone,
                              translate_language_id bigint NOT NULL
);
ALTER TABLE ONLY public.books ALTER COLUMN id SET (pg_attver=27651360);
ALTER TABLE ONLY public.books ALTER COLUMN title SET (pg_attver=27651360);
ALTER TABLE ONLY public.books ALTER COLUMN year SET (pg_attver=27651360);
ALTER TABLE ONLY public.books ALTER COLUMN author_id SET (pg_attver=27651360);
ALTER TABLE ONLY public.books ALTER COLUMN language_id SET (pg_attver=27651360);
ALTER TABLE ONLY public.books ALTER COLUMN created_at SET (pg_attver=27651360);
ALTER TABLE ONLY public.books ALTER COLUMN updated_at SET (pg_attver=27651360);
ALTER TABLE ONLY public.books ALTER COLUMN translate_language_id SET (pg_attver=27718192);


ALTER TABLE public.books OWNER TO admin;

--
-- TOC entry 264 (class 1259 OID 16728)
-- Name: books_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.books_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.books_id_seq OWNER TO admin;

--
-- TOC entry 3705 (class 0 OID 0)
-- Dependencies: 264
-- Name: books_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.books_id_seq OWNED BY public.books.id;


--
-- TOC entry 223 (class 1259 OID 16422)
-- Name: cache; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.cache (
                              key character varying(255) NOT NULL,
                              value text NOT NULL,
                              expiration bigint NOT NULL
);
ALTER TABLE ONLY public.cache ALTER COLUMN key SET (pg_attver=27033856);
ALTER TABLE ONLY public.cache ALTER COLUMN value SET (pg_attver=27033856);
ALTER TABLE ONLY public.cache ALTER COLUMN expiration SET (pg_attver=27033856);


ALTER TABLE public.cache OWNER TO admin;

--
-- TOC entry 224 (class 1259 OID 16430)
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.cache_locks (
                                    key character varying(255) NOT NULL,
                                    owner character varying(255) NOT NULL,
                                    expiration bigint NOT NULL
);
ALTER TABLE ONLY public.cache_locks ALTER COLUMN key SET (pg_attver=27048408);
ALTER TABLE ONLY public.cache_locks ALTER COLUMN owner SET (pg_attver=27048408);
ALTER TABLE ONLY public.cache_locks ALTER COLUMN expiration SET (pg_attver=27048408);


ALTER TABLE public.cache_locks OWNER TO admin;

--
-- TOC entry 267 (class 1259 OID 16746)
-- Name: chapters; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.chapters (
                                 id bigint NOT NULL,
                                 number integer NOT NULL,
                                 name character varying(255),
                                 book_id bigint NOT NULL,
                                 content text NOT NULL,
                                 created_at timestamp(0) without time zone,
                                 updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.chapters ALTER COLUMN id SET (pg_attver=27681920);
ALTER TABLE ONLY public.chapters ALTER COLUMN number SET (pg_attver=27681920);
ALTER TABLE ONLY public.chapters ALTER COLUMN name SET (pg_attver=27681920);
ALTER TABLE ONLY public.chapters ALTER COLUMN book_id SET (pg_attver=27681920);
ALTER TABLE ONLY public.chapters ALTER COLUMN content SET (pg_attver=27681920);
ALTER TABLE ONLY public.chapters ALTER COLUMN created_at SET (pg_attver=27681920);
ALTER TABLE ONLY public.chapters ALTER COLUMN updated_at SET (pg_attver=27681920);


ALTER TABLE public.chapters OWNER TO admin;

--
-- TOC entry 266 (class 1259 OID 16745)
-- Name: chapters_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.chapters_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.chapters_id_seq OWNER TO admin;

--
-- TOC entry 3706 (class 0 OID 0)
-- Dependencies: 266
-- Name: chapters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.chapters_id_seq OWNED BY public.chapters.id;


--
-- TOC entry 261 (class 1259 OID 16698)
-- Name: comments; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.comments (
                                 id bigint NOT NULL,
                                 post_id bigint NOT NULL,
                                 user_id bigint NOT NULL,
                                 text text NOT NULL,
                                 "time" timestamp(0) without time zone NOT NULL,
                                 is_fixed boolean DEFAULT false NOT NULL,
                                 created_at timestamp(0) without time zone,
                                 updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.comments ALTER COLUMN id SET (pg_attver=27564120);
ALTER TABLE ONLY public.comments ALTER COLUMN post_id SET (pg_attver=27564120);
ALTER TABLE ONLY public.comments ALTER COLUMN user_id SET (pg_attver=27564120);
ALTER TABLE ONLY public.comments ALTER COLUMN text SET (pg_attver=27564120);
ALTER TABLE ONLY public.comments ALTER COLUMN "time" SET (pg_attver=27564120);
ALTER TABLE ONLY public.comments ALTER COLUMN is_fixed SET (pg_attver=27564120);
ALTER TABLE ONLY public.comments ALTER COLUMN created_at SET (pg_attver=27564120);
ALTER TABLE ONLY public.comments ALTER COLUMN updated_at SET (pg_attver=27564120);


ALTER TABLE public.comments OWNER TO admin;

--
-- TOC entry 260 (class 1259 OID 16697)
-- Name: comments_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.comments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.comments_id_seq OWNER TO admin;

--
-- TOC entry 3707 (class 0 OID 0)
-- Dependencies: 260
-- Name: comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.comments_id_seq OWNED BY public.comments.id;


--
-- TOC entry 239 (class 1259 OID 16531)
-- Name: courses; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.courses (
                                id bigint NOT NULL,
                                word_translation_id bigint NOT NULL,
                                user_id bigint NOT NULL,
                                repeat integer DEFAULT 0 NOT NULL,
                                status integer DEFAULT 1 NOT NULL,
                                last_time_repeated timestamp(0) without time zone,
                                created_at timestamp(0) without time zone,
                                updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.courses ALTER COLUMN id SET (pg_attver=27264648);
ALTER TABLE ONLY public.courses ALTER COLUMN word_translation_id SET (pg_attver=27264648);
ALTER TABLE ONLY public.courses ALTER COLUMN user_id SET (pg_attver=27264648);
ALTER TABLE ONLY public.courses ALTER COLUMN repeat SET (pg_attver=27264648);
ALTER TABLE ONLY public.courses ALTER COLUMN status SET (pg_attver=27264648);
ALTER TABLE ONLY public.courses ALTER COLUMN last_time_repeated SET (pg_attver=27264648);
ALTER TABLE ONLY public.courses ALTER COLUMN created_at SET (pg_attver=27264648);
ALTER TABLE ONLY public.courses ALTER COLUMN updated_at SET (pg_attver=27264648);


ALTER TABLE public.courses OWNER TO admin;

--
-- TOC entry 238 (class 1259 OID 16530)
-- Name: courses_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.courses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.courses_id_seq OWNER TO admin;

--
-- TOC entry 3708 (class 0 OID 0)
-- Dependencies: 238
-- Name: courses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.courses_id_seq OWNED BY public.courses.id;


--
-- TOC entry 245 (class 1259 OID 16574)
-- Name: error_logs; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.error_logs (
                                   id bigint NOT NULL,
                                   trace text NOT NULL,
                                   message text NOT NULL,
                                   "time" timestamp(0) without time zone NOT NULL,
                                   created_at timestamp(0) without time zone,
                                   updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.error_logs ALTER COLUMN id SET (pg_attver=27341976);
ALTER TABLE ONLY public.error_logs ALTER COLUMN trace SET (pg_attver=27341976);
ALTER TABLE ONLY public.error_logs ALTER COLUMN message SET (pg_attver=27341976);
ALTER TABLE ONLY public.error_logs ALTER COLUMN "time" SET (pg_attver=27341976);
ALTER TABLE ONLY public.error_logs ALTER COLUMN created_at SET (pg_attver=27341976);
ALTER TABLE ONLY public.error_logs ALTER COLUMN updated_at SET (pg_attver=27341976);


ALTER TABLE public.error_logs OWNER TO admin;

--
-- TOC entry 244 (class 1259 OID 16573)
-- Name: error_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.error_logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.error_logs_id_seq OWNER TO admin;

--
-- TOC entry 3709 (class 0 OID 0)
-- Dependencies: 244
-- Name: error_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.error_logs_id_seq OWNED BY public.error_logs.id;


--
-- TOC entry 229 (class 1259 OID 16456)
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.failed_jobs (
                                    id bigint NOT NULL,
                                    uuid character varying(255) NOT NULL,
                                    connection character varying(255) NOT NULL,
                                    queue character varying(255) NOT NULL,
                                    payload text NOT NULL,
                                    exception text NOT NULL,
                                    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);
ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET (pg_attver=27106312);
ALTER TABLE ONLY public.failed_jobs ALTER COLUMN uuid SET (pg_attver=27106312);
ALTER TABLE ONLY public.failed_jobs ALTER COLUMN connection SET (pg_attver=27106312);
ALTER TABLE ONLY public.failed_jobs ALTER COLUMN queue SET (pg_attver=27106312);
ALTER TABLE ONLY public.failed_jobs ALTER COLUMN payload SET (pg_attver=27106312);
ALTER TABLE ONLY public.failed_jobs ALTER COLUMN exception SET (pg_attver=27106312);
ALTER TABLE ONLY public.failed_jobs ALTER COLUMN failed_at SET (pg_attver=27106312);


ALTER TABLE public.failed_jobs OWNER TO admin;

--
-- TOC entry 228 (class 1259 OID 16455)
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.failed_jobs_id_seq OWNER TO admin;

--
-- TOC entry 3710 (class 0 OID 0)
-- Dependencies: 228
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- TOC entry 227 (class 1259 OID 16448)
-- Name: job_batches; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.job_batches (
                                    id character varying(255) NOT NULL,
                                    name character varying(255) NOT NULL,
                                    total_jobs integer NOT NULL,
                                    pending_jobs integer NOT NULL,
                                    failed_jobs integer NOT NULL,
                                    failed_job_ids text NOT NULL,
                                    options text,
                                    cancelled_at integer,
                                    created_at integer NOT NULL,
                                    finished_at integer
);
ALTER TABLE ONLY public.job_batches ALTER COLUMN id SET (pg_attver=27086848);
ALTER TABLE ONLY public.job_batches ALTER COLUMN name SET (pg_attver=27086848);
ALTER TABLE ONLY public.job_batches ALTER COLUMN total_jobs SET (pg_attver=27086848);
ALTER TABLE ONLY public.job_batches ALTER COLUMN pending_jobs SET (pg_attver=27086848);
ALTER TABLE ONLY public.job_batches ALTER COLUMN failed_jobs SET (pg_attver=27086848);
ALTER TABLE ONLY public.job_batches ALTER COLUMN failed_job_ids SET (pg_attver=27086848);
ALTER TABLE ONLY public.job_batches ALTER COLUMN options SET (pg_attver=27086848);
ALTER TABLE ONLY public.job_batches ALTER COLUMN cancelled_at SET (pg_attver=27086848);
ALTER TABLE ONLY public.job_batches ALTER COLUMN created_at SET (pg_attver=27086848);
ALTER TABLE ONLY public.job_batches ALTER COLUMN finished_at SET (pg_attver=27086848);


ALTER TABLE public.job_batches OWNER TO admin;

--
-- TOC entry 226 (class 1259 OID 16439)
-- Name: jobs; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.jobs (
                             id bigint NOT NULL,
                             queue character varying(255) NOT NULL,
                             payload text NOT NULL,
                             attempts smallint NOT NULL,
                             reserved_at integer,
                             available_at integer NOT NULL,
                             created_at integer NOT NULL
);
ALTER TABLE ONLY public.jobs ALTER COLUMN id SET (pg_attver=27069688);
ALTER TABLE ONLY public.jobs ALTER COLUMN queue SET (pg_attver=27069688);
ALTER TABLE ONLY public.jobs ALTER COLUMN payload SET (pg_attver=27069688);
ALTER TABLE ONLY public.jobs ALTER COLUMN attempts SET (pg_attver=27069688);
ALTER TABLE ONLY public.jobs ALTER COLUMN reserved_at SET (pg_attver=27069688);
ALTER TABLE ONLY public.jobs ALTER COLUMN available_at SET (pg_attver=27069688);
ALTER TABLE ONLY public.jobs ALTER COLUMN created_at SET (pg_attver=27069688);


ALTER TABLE public.jobs OWNER TO admin;

--
-- TOC entry 225 (class 1259 OID 16438)
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jobs_id_seq OWNER TO admin;

--
-- TOC entry 3711 (class 0 OID 0)
-- Dependencies: 225
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- TOC entry 233 (class 1259 OID 16482)
-- Name: languages; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.languages (
                                  id bigint NOT NULL,
                                  name character varying(255) NOT NULL,
                                  code character varying(255) NOT NULL,
                                  created_at timestamp(0) without time zone,
                                  updated_at timestamp(0) without time zone,
                                  is_active boolean DEFAULT false NOT NULL
);
ALTER TABLE ONLY public.languages ALTER COLUMN id SET (pg_attver=27173832);
ALTER TABLE ONLY public.languages ALTER COLUMN name SET (pg_attver=27173832);
ALTER TABLE ONLY public.languages ALTER COLUMN code SET (pg_attver=27173832);
ALTER TABLE ONLY public.languages ALTER COLUMN created_at SET (pg_attver=27173832);
ALTER TABLE ONLY public.languages ALTER COLUMN updated_at SET (pg_attver=27173832);
ALTER TABLE ONLY public.languages ALTER COLUMN is_active SET (pg_attver=27415600);


ALTER TABLE public.languages OWNER TO admin;

--
-- TOC entry 232 (class 1259 OID 16481)
-- Name: languages_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.languages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.languages_id_seq OWNER TO admin;

--
-- TOC entry 3712 (class 0 OID 0)
-- Dependencies: 232
-- Name: languages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.languages_id_seq OWNED BY public.languages.id;


--
-- TOC entry 218 (class 1259 OID 16391)
-- Name: migrations; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.migrations (
                                   id integer NOT NULL,
                                   migration character varying(255) NOT NULL,
                                   batch integer NOT NULL
);
ALTER TABLE ONLY public.migrations ALTER COLUMN id SET (pg_attver=26866880);
ALTER TABLE ONLY public.migrations ALTER COLUMN migration SET (pg_attver=26866880);
ALTER TABLE ONLY public.migrations ALTER COLUMN batch SET (pg_attver=26866880);


ALTER TABLE public.migrations OWNER TO admin;

--
-- TOC entry 217 (class 1259 OID 16390)
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO admin;

--
-- TOC entry 3713 (class 0 OID 0)
-- Dependencies: 217
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- TOC entry 221 (class 1259 OID 16406)
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.password_reset_tokens (
                                              email character varying(255) NOT NULL,
                                              token character varying(255) NOT NULL,
                                              created_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.password_reset_tokens ALTER COLUMN email SET (pg_attver=26984016);
ALTER TABLE ONLY public.password_reset_tokens ALTER COLUMN token SET (pg_attver=26984016);
ALTER TABLE ONLY public.password_reset_tokens ALTER COLUMN created_at SET (pg_attver=26984016);


ALTER TABLE public.password_reset_tokens OWNER TO admin;

--
-- TOC entry 231 (class 1259 OID 16469)
-- Name: personal_access_tokens; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.personal_access_tokens (
                                               id bigint NOT NULL,
                                               tokenable_type character varying(255) NOT NULL,
                                               tokenable_id bigint NOT NULL,
                                               name text NOT NULL,
                                               token character varying(64) NOT NULL,
                                               abilities text,
                                               last_used_at timestamp(0) without time zone,
                                               expires_at timestamp(0) without time zone,
                                               created_at timestamp(0) without time zone,
                                               updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET (pg_attver=27143576);
ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN tokenable_type SET (pg_attver=27143576);
ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN tokenable_id SET (pg_attver=27143576);
ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN name SET (pg_attver=27143576);
ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN token SET (pg_attver=27143576);
ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN abilities SET (pg_attver=27143576);
ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN last_used_at SET (pg_attver=27143576);
ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN expires_at SET (pg_attver=27143576);
ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN created_at SET (pg_attver=27143576);
ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN updated_at SET (pg_attver=27143576);


ALTER TABLE public.personal_access_tokens OWNER TO admin;

--
-- TOC entry 230 (class 1259 OID 16468)
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.personal_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personal_access_tokens_id_seq OWNER TO admin;

--
-- TOC entry 3714 (class 0 OID 0)
-- Dependencies: 230
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.personal_access_tokens_id_seq OWNED BY public.personal_access_tokens.id;


--
-- TOC entry 247 (class 1259 OID 16583)
-- Name: posts; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.posts (
                              id bigint NOT NULL,
                              title character varying(255) NOT NULL,
                              content text NOT NULL,
                              date timestamp(0) without time zone NOT NULL,
                              language_id bigint NOT NULL,
                              created_at timestamp(0) without time zone,
                              updated_at timestamp(0) without time zone,
                              user_id bigint NOT NULL,
                              address character varying(255),
                              status integer DEFAULT 2 NOT NULL,
                              views_count integer DEFAULT 0 NOT NULL,
                              likes_count integer DEFAULT 0 NOT NULL,
                              dislikes_count integer DEFAULT 0 NOT NULL
);
ALTER TABLE ONLY public.posts ALTER COLUMN id SET (pg_attver=27362904);
ALTER TABLE ONLY public.posts ALTER COLUMN title SET (pg_attver=27362904);
ALTER TABLE ONLY public.posts ALTER COLUMN content SET (pg_attver=27362904);
ALTER TABLE ONLY public.posts ALTER COLUMN date SET (pg_attver=27362904);
ALTER TABLE ONLY public.posts ALTER COLUMN language_id SET (pg_attver=27362904);
ALTER TABLE ONLY public.posts ALTER COLUMN created_at SET (pg_attver=27362904);
ALTER TABLE ONLY public.posts ALTER COLUMN updated_at SET (pg_attver=27362904);
ALTER TABLE ONLY public.posts ALTER COLUMN user_id SET (pg_attver=27408648);
ALTER TABLE ONLY public.posts ALTER COLUMN address SET (pg_attver=27413072);
ALTER TABLE ONLY public.posts ALTER COLUMN status SET (pg_attver=27413512);
ALTER TABLE ONLY public.posts ALTER COLUMN views_count SET (pg_attver=27450760);
ALTER TABLE ONLY public.posts ALTER COLUMN likes_count SET (pg_attver=27452048);
ALTER TABLE ONLY public.posts ALTER COLUMN dislikes_count SET (pg_attver=27453312);


ALTER TABLE public.posts OWNER TO admin;

--
-- TOC entry 246 (class 1259 OID 16582)
-- Name: posts_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.posts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.posts_id_seq OWNER TO admin;

--
-- TOC entry 3715 (class 0 OID 0)
-- Dependencies: 246
-- Name: posts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.posts_id_seq OWNED BY public.posts.id;


--
-- TOC entry 253 (class 1259 OID 16640)
-- Name: reactions; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.reactions (
                                  id bigint NOT NULL,
                                  user_id bigint NOT NULL,
                                  post_id bigint NOT NULL,
                                  status integer NOT NULL,
                                  created_at timestamp(0) without time zone,
                                  updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.reactions ALTER COLUMN id SET (pg_attver=27460560);
ALTER TABLE ONLY public.reactions ALTER COLUMN user_id SET (pg_attver=27460560);
ALTER TABLE ONLY public.reactions ALTER COLUMN post_id SET (pg_attver=27460560);
ALTER TABLE ONLY public.reactions ALTER COLUMN status SET (pg_attver=27460560);
ALTER TABLE ONLY public.reactions ALTER COLUMN created_at SET (pg_attver=27460560);
ALTER TABLE ONLY public.reactions ALTER COLUMN updated_at SET (pg_attver=27460560);


ALTER TABLE public.reactions OWNER TO admin;

--
-- TOC entry 252 (class 1259 OID 16639)
-- Name: reactions_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.reactions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reactions_id_seq OWNER TO admin;

--
-- TOC entry 3716 (class 0 OID 0)
-- Dependencies: 252
-- Name: reactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.reactions_id_seq OWNED BY public.reactions.id;


--
-- TOC entry 271 (class 1259 OID 16772)
-- Name: rules; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.rules (
                              id bigint NOT NULL,
                              language_id bigint NOT NULL,
                              target_language_id bigint NOT NULL,
                              number integer NOT NULL,
                              title character varying(255) NOT NULL,
                              content text NOT NULL,
                              created_at timestamp(0) without time zone,
                              updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.rules ALTER COLUMN id SET (pg_attver=27728272);
ALTER TABLE ONLY public.rules ALTER COLUMN language_id SET (pg_attver=27728272);
ALTER TABLE ONLY public.rules ALTER COLUMN target_language_id SET (pg_attver=27728272);
ALTER TABLE ONLY public.rules ALTER COLUMN number SET (pg_attver=27728272);
ALTER TABLE ONLY public.rules ALTER COLUMN title SET (pg_attver=27728272);
ALTER TABLE ONLY public.rules ALTER COLUMN content SET (pg_attver=27728272);
ALTER TABLE ONLY public.rules ALTER COLUMN created_at SET (pg_attver=27728272);
ALTER TABLE ONLY public.rules ALTER COLUMN updated_at SET (pg_attver=27728272);


ALTER TABLE public.rules OWNER TO admin;

--
-- TOC entry 270 (class 1259 OID 16771)
-- Name: rules_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.rules_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.rules_id_seq OWNER TO admin;

--
-- TOC entry 3717 (class 0 OID 0)
-- Dependencies: 270
-- Name: rules_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.rules_id_seq OWNED BY public.rules.id;


--
-- TOC entry 222 (class 1259 OID 16413)
-- Name: sessions; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.sessions (
                                 id character varying(255) NOT NULL,
                                 user_id bigint,
                                 ip_address character varying(45),
                                 user_agent text,
                                 payload text NOT NULL,
                                 last_activity integer NOT NULL
);
ALTER TABLE ONLY public.sessions ALTER COLUMN id SET (pg_attver=27004760);
ALTER TABLE ONLY public.sessions ALTER COLUMN user_id SET (pg_attver=27004760);
ALTER TABLE ONLY public.sessions ALTER COLUMN ip_address SET (pg_attver=27004760);
ALTER TABLE ONLY public.sessions ALTER COLUMN user_agent SET (pg_attver=27004760);
ALTER TABLE ONLY public.sessions ALTER COLUMN payload SET (pg_attver=27004760);
ALTER TABLE ONLY public.sessions ALTER COLUMN last_activity SET (pg_attver=27004760);


ALTER TABLE public.sessions OWNER TO admin;

--
-- TOC entry 251 (class 1259 OID 16622)
-- Name: suggestions; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.suggestions (
                                    id bigint NOT NULL,
                                    message text,
                                    date timestamp(0) without time zone,
                                    user_id bigint NOT NULL,
                                    status boolean DEFAULT false NOT NULL,
                                    created_at timestamp(0) without time zone,
                                    updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.suggestions ALTER COLUMN id SET (pg_attver=27425096);
ALTER TABLE ONLY public.suggestions ALTER COLUMN message SET (pg_attver=27425096);
ALTER TABLE ONLY public.suggestions ALTER COLUMN date SET (pg_attver=27425096);
ALTER TABLE ONLY public.suggestions ALTER COLUMN user_id SET (pg_attver=27425096);
ALTER TABLE ONLY public.suggestions ALTER COLUMN status SET (pg_attver=27425096);
ALTER TABLE ONLY public.suggestions ALTER COLUMN created_at SET (pg_attver=27425096);
ALTER TABLE ONLY public.suggestions ALTER COLUMN updated_at SET (pg_attver=27425096);


ALTER TABLE public.suggestions OWNER TO admin;

--
-- TOC entry 250 (class 1259 OID 16621)
-- Name: suggestions_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.suggestions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.suggestions_id_seq OWNER TO admin;

--
-- TOC entry 3718 (class 0 OID 0)
-- Dependencies: 250
-- Name: suggestions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.suggestions_id_seq OWNED BY public.suggestions.id;


--
-- TOC entry 241 (class 1259 OID 16550)
-- Name: tokens; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.tokens (
                               id bigint NOT NULL,
                               refresh_token text NOT NULL,
                               user_id bigint NOT NULL,
                               ip_address character varying(255) NOT NULL,
                               user_agent character varying(255) NOT NULL,
                               is_revoked boolean DEFAULT false NOT NULL,
                               created_at timestamp(0) without time zone,
                               updated_at timestamp(0) without time zone,
                               expires_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.tokens ALTER COLUMN id SET (pg_attver=27294336);
ALTER TABLE ONLY public.tokens ALTER COLUMN refresh_token SET (pg_attver=27294336);
ALTER TABLE ONLY public.tokens ALTER COLUMN user_id SET (pg_attver=27294336);
ALTER TABLE ONLY public.tokens ALTER COLUMN ip_address SET (pg_attver=27294336);
ALTER TABLE ONLY public.tokens ALTER COLUMN user_agent SET (pg_attver=27294336);
ALTER TABLE ONLY public.tokens ALTER COLUMN is_revoked SET (pg_attver=27294336);
ALTER TABLE ONLY public.tokens ALTER COLUMN created_at SET (pg_attver=27294336);
ALTER TABLE ONLY public.tokens ALTER COLUMN updated_at SET (pg_attver=27294336);
ALTER TABLE ONLY public.tokens ALTER COLUMN expires_at SET (pg_attver=27603928);


ALTER TABLE public.tokens OWNER TO admin;

--
-- TOC entry 240 (class 1259 OID 16549)
-- Name: tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tokens_id_seq OWNER TO admin;

--
-- TOC entry 3719 (class 0 OID 0)
-- Dependencies: 240
-- Name: tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.tokens_id_seq OWNED BY public.tokens.id;


--
-- TOC entry 269 (class 1259 OID 16760)
-- Name: transfers; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.transfers (
                                  id bigint NOT NULL,
                                  name character varying(255) NOT NULL,
                                  "time" timestamp(0) without time zone NOT NULL,
                                  created_at timestamp(0) without time zone,
                                  updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.transfers ALTER COLUMN id SET (pg_attver=27708296);
ALTER TABLE ONLY public.transfers ALTER COLUMN name SET (pg_attver=27708296);
ALTER TABLE ONLY public.transfers ALTER COLUMN "time" SET (pg_attver=27708296);
ALTER TABLE ONLY public.transfers ALTER COLUMN created_at SET (pg_attver=27708296);
ALTER TABLE ONLY public.transfers ALTER COLUMN updated_at SET (pg_attver=27708296);


ALTER TABLE public.transfers OWNER TO admin;

--
-- TOC entry 268 (class 1259 OID 16759)
-- Name: transfers_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.transfers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.transfers_id_seq OWNER TO admin;

--
-- TOC entry 3720 (class 0 OID 0)
-- Dependencies: 268
-- Name: transfers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.transfers_id_seq OWNED BY public.transfers.id;


--
-- TOC entry 220 (class 1259 OID 16398)
-- Name: users; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.users (
                              id bigint NOT NULL,
                              name character varying(255) NOT NULL,
                              email character varying(255),
                              email_verified_at timestamp(0) without time zone,
                              password character varying(255) NOT NULL,
                              remember_token character varying(100),
                              created_at timestamp(0) without time zone,
                              updated_at timestamp(0) without time zone,
                              base_language_id bigint NOT NULL,
                              target_language_id bigint NOT NULL,
                              role integer DEFAULT 2 NOT NULL,
                              is_banned boolean DEFAULT false NOT NULL
);
ALTER TABLE ONLY public.users ALTER COLUMN id SET (pg_attver=26954352);
ALTER TABLE ONLY public.users ALTER COLUMN name SET (pg_attver=26954352);
ALTER TABLE ONLY public.users ALTER COLUMN email SET (pg_attver=26954352);
ALTER TABLE ONLY public.users ALTER COLUMN email_verified_at SET (pg_attver=26954352);
ALTER TABLE ONLY public.users ALTER COLUMN password SET (pg_attver=26954352);
ALTER TABLE ONLY public.users ALTER COLUMN remember_token SET (pg_attver=26954352);
ALTER TABLE ONLY public.users ALTER COLUMN created_at SET (pg_attver=26954352);
ALTER TABLE ONLY public.users ALTER COLUMN updated_at SET (pg_attver=26954352);
ALTER TABLE ONLY public.users ALTER COLUMN base_language_id SET (pg_attver=27196688);
ALTER TABLE ONLY public.users ALTER COLUMN target_language_id SET (pg_attver=27201696);
ALTER TABLE ONLY public.users ALTER COLUMN role SET (pg_attver=27206264);
ALTER TABLE ONLY public.users ALTER COLUMN is_banned SET (pg_attver=27406824);


ALTER TABLE public.users OWNER TO admin;

--
-- TOC entry 219 (class 1259 OID 16397)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO admin;

--
-- TOC entry 3721 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 243 (class 1259 OID 16565)
-- Name: visits; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.visits (
                               id bigint NOT NULL,
                               path character varying(255) NOT NULL,
                               ip character varying(255) NOT NULL,
                               user_agent character varying(255) NOT NULL,
                               "time" timestamp(0) without time zone NOT NULL,
                               created_at timestamp(0) without time zone,
                               updated_at timestamp(0) without time zone,
                               country character varying(255),
                               code character varying(255),
                               city character varying(255)
);
ALTER TABLE ONLY public.visits ALTER COLUMN id SET (pg_attver=27321024);
ALTER TABLE ONLY public.visits ALTER COLUMN path SET (pg_attver=27321024);
ALTER TABLE ONLY public.visits ALTER COLUMN ip SET (pg_attver=27321024);
ALTER TABLE ONLY public.visits ALTER COLUMN user_agent SET (pg_attver=27321024);
ALTER TABLE ONLY public.visits ALTER COLUMN "time" SET (pg_attver=27321024);
ALTER TABLE ONLY public.visits ALTER COLUMN created_at SET (pg_attver=27321024);
ALTER TABLE ONLY public.visits ALTER COLUMN updated_at SET (pg_attver=27321024);
ALTER TABLE ONLY public.visits ALTER COLUMN country SET (pg_attver=27596864);
ALTER TABLE ONLY public.visits ALTER COLUMN code SET (pg_attver=27597304);
ALTER TABLE ONLY public.visits ALTER COLUMN city SET (pg_attver=27597744);


ALTER TABLE public.visits OWNER TO admin;

--
-- TOC entry 242 (class 1259 OID 16564)
-- Name: visits_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.visits_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.visits_id_seq OWNER TO admin;

--
-- TOC entry 3722 (class 0 OID 0)
-- Dependencies: 242
-- Name: visits_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.visits_id_seq OWNED BY public.visits.id;


--
-- TOC entry 259 (class 1259 OID 16681)
-- Name: voices; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.voices (
                               id bigint NOT NULL,
                               user_id bigint NOT NULL,
                               vote_option_id bigint NOT NULL,
                               "time" timestamp(0) without time zone NOT NULL,
                               created_at timestamp(0) without time zone,
                               updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.voices ALTER COLUMN id SET (pg_attver=27530464);
ALTER TABLE ONLY public.voices ALTER COLUMN user_id SET (pg_attver=27530464);
ALTER TABLE ONLY public.voices ALTER COLUMN vote_option_id SET (pg_attver=27530464);
ALTER TABLE ONLY public.voices ALTER COLUMN "time" SET (pg_attver=27530464);
ALTER TABLE ONLY public.voices ALTER COLUMN created_at SET (pg_attver=27530464);
ALTER TABLE ONLY public.voices ALTER COLUMN updated_at SET (pg_attver=27530464);


ALTER TABLE public.voices OWNER TO admin;

--
-- TOC entry 258 (class 1259 OID 16680)
-- Name: voices_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.voices_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.voices_id_seq OWNER TO admin;

--
-- TOC entry 3723 (class 0 OID 0)
-- Dependencies: 258
-- Name: voices_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.voices_id_seq OWNED BY public.voices.id;


--
-- TOC entry 257 (class 1259 OID 16667)
-- Name: vote_options; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.vote_options (
                                     id bigint NOT NULL,
                                     vote_id bigint NOT NULL,
                                     title character varying(255) NOT NULL,
                                     content character varying(255),
                                     created_at timestamp(0) without time zone,
                                     updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.vote_options ALTER COLUMN id SET (pg_attver=27505304);
ALTER TABLE ONLY public.vote_options ALTER COLUMN vote_id SET (pg_attver=27505304);
ALTER TABLE ONLY public.vote_options ALTER COLUMN title SET (pg_attver=27505304);
ALTER TABLE ONLY public.vote_options ALTER COLUMN content SET (pg_attver=27505304);
ALTER TABLE ONLY public.vote_options ALTER COLUMN created_at SET (pg_attver=27505304);
ALTER TABLE ONLY public.vote_options ALTER COLUMN updated_at SET (pg_attver=27505304);


ALTER TABLE public.vote_options OWNER TO admin;

--
-- TOC entry 256 (class 1259 OID 16666)
-- Name: vote_options_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.vote_options_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vote_options_id_seq OWNER TO admin;

--
-- TOC entry 3724 (class 0 OID 0)
-- Dependencies: 256
-- Name: vote_options_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.vote_options_id_seq OWNED BY public.vote_options.id;


--
-- TOC entry 255 (class 1259 OID 16657)
-- Name: votes; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.votes (
                              id bigint NOT NULL,
                              title text NOT NULL,
                              content text NOT NULL,
                              is_active boolean DEFAULT false NOT NULL,
                              created_at timestamp(0) without time zone,
                              updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.votes ALTER COLUMN id SET (pg_attver=27483392);
ALTER TABLE ONLY public.votes ALTER COLUMN title SET (pg_attver=27483392);
ALTER TABLE ONLY public.votes ALTER COLUMN content SET (pg_attver=27483392);
ALTER TABLE ONLY public.votes ALTER COLUMN is_active SET (pg_attver=27483392);
ALTER TABLE ONLY public.votes ALTER COLUMN created_at SET (pg_attver=27483392);
ALTER TABLE ONLY public.votes ALTER COLUMN updated_at SET (pg_attver=27483392);


ALTER TABLE public.votes OWNER TO admin;

--
-- TOC entry 254 (class 1259 OID 16656)
-- Name: votes_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.votes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.votes_id_seq OWNER TO admin;

--
-- TOC entry 3725 (class 0 OID 0)
-- Dependencies: 254
-- Name: votes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.votes_id_seq OWNED BY public.votes.id;


--
-- TOC entry 237 (class 1259 OID 16514)
-- Name: word_translations; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.word_translations (
                                          id bigint NOT NULL,
                                          word_id bigint NOT NULL,
                                          target_language_id bigint NOT NULL,
                                          translation character varying(255),
                                          created_at timestamp(0) without time zone,
                                          updated_at timestamp(0) without time zone
);
ALTER TABLE ONLY public.word_translations ALTER COLUMN id SET (pg_attver=27241504);
ALTER TABLE ONLY public.word_translations ALTER COLUMN word_id SET (pg_attver=27241504);
ALTER TABLE ONLY public.word_translations ALTER COLUMN target_language_id SET (pg_attver=27241504);
ALTER TABLE ONLY public.word_translations ALTER COLUMN translation SET (pg_attver=27241504);
ALTER TABLE ONLY public.word_translations ALTER COLUMN created_at SET (pg_attver=27241504);
ALTER TABLE ONLY public.word_translations ALTER COLUMN updated_at SET (pg_attver=27241504);


ALTER TABLE public.word_translations OWNER TO admin;

--
-- TOC entry 236 (class 1259 OID 16513)
-- Name: word_translations_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.word_translations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.word_translations_id_seq OWNER TO admin;

--
-- TOC entry 3726 (class 0 OID 0)
-- Dependencies: 236
-- Name: word_translations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.word_translations_id_seq OWNED BY public.word_translations.id;


--
-- TOC entry 235 (class 1259 OID 16502)
-- Name: words; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.words (
                              id bigint NOT NULL,
                              text character varying(255) NOT NULL,
                              language_id bigint NOT NULL,
                              level integer NOT NULL,
                              created_at timestamp(0) without time zone,
                              updated_at timestamp(0) without time zone,
                              transcription character varying(255)
);
ALTER TABLE ONLY public.words ALTER COLUMN id SET (pg_attver=27214144);
ALTER TABLE ONLY public.words ALTER COLUMN text SET (pg_attver=27214144);
ALTER TABLE ONLY public.words ALTER COLUMN language_id SET (pg_attver=27214144);
ALTER TABLE ONLY public.words ALTER COLUMN level SET (pg_attver=27214144);
ALTER TABLE ONLY public.words ALTER COLUMN created_at SET (pg_attver=27214144);
ALTER TABLE ONLY public.words ALTER COLUMN updated_at SET (pg_attver=27214144);
ALTER TABLE ONLY public.words ALTER COLUMN transcription SET (pg_attver=27589544);


ALTER TABLE public.words OWNER TO admin;

--
-- TOC entry 234 (class 1259 OID 16501)
-- Name: words_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.words_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.words_id_seq OWNER TO admin;

--
-- TOC entry 3727 (class 0 OID 0)
-- Dependencies: 234
-- Name: words_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.words_id_seq OWNED BY public.words.id;


--
-- TOC entry 3448 (class 2604 OID 16725)
-- Name: authors id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.authors ALTER COLUMN id SET DEFAULT nextval('public.authors_id_seq'::regclass);


--
-- TOC entry 3438 (class 2604 OID 16600)
-- Name: available_languages id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.available_languages ALTER COLUMN id SET DEFAULT nextval('public.available_languages_id_seq'::regclass);


--
-- TOC entry 3449 (class 2604 OID 16732)
-- Name: books id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.books ALTER COLUMN id SET DEFAULT nextval('public.books_id_seq'::regclass);


--
-- TOC entry 3450 (class 2604 OID 16749)
-- Name: chapters id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chapters ALTER COLUMN id SET DEFAULT nextval('public.chapters_id_seq'::regclass);


--
-- TOC entry 3446 (class 2604 OID 16701)
-- Name: comments id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.comments ALTER COLUMN id SET DEFAULT nextval('public.comments_id_seq'::regclass);


--
-- TOC entry 3426 (class 2604 OID 16534)
-- Name: courses id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.courses ALTER COLUMN id SET DEFAULT nextval('public.courses_id_seq'::regclass);


--
-- TOC entry 3432 (class 2604 OID 16577)
-- Name: error_logs id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.error_logs ALTER COLUMN id SET DEFAULT nextval('public.error_logs_id_seq'::regclass);


--
-- TOC entry 3419 (class 2604 OID 16459)
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- TOC entry 3418 (class 2604 OID 16442)
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- TOC entry 3422 (class 2604 OID 16485)
-- Name: languages id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.languages ALTER COLUMN id SET DEFAULT nextval('public.languages_id_seq'::regclass);


--
-- TOC entry 3414 (class 2604 OID 16394)
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- TOC entry 3421 (class 2604 OID 16472)
-- Name: personal_access_tokens id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.personal_access_tokens_id_seq'::regclass);


--
-- TOC entry 3433 (class 2604 OID 16586)
-- Name: posts id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.posts ALTER COLUMN id SET DEFAULT nextval('public.posts_id_seq'::regclass);


--
-- TOC entry 3441 (class 2604 OID 16643)
-- Name: reactions id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.reactions ALTER COLUMN id SET DEFAULT nextval('public.reactions_id_seq'::regclass);


--
-- TOC entry 3452 (class 2604 OID 16775)
-- Name: rules id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.rules ALTER COLUMN id SET DEFAULT nextval('public.rules_id_seq'::regclass);


--
-- TOC entry 3439 (class 2604 OID 16625)
-- Name: suggestions id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.suggestions ALTER COLUMN id SET DEFAULT nextval('public.suggestions_id_seq'::regclass);


--
-- TOC entry 3429 (class 2604 OID 16553)
-- Name: tokens id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.tokens ALTER COLUMN id SET DEFAULT nextval('public.tokens_id_seq'::regclass);


--
-- TOC entry 3451 (class 2604 OID 16763)
-- Name: transfers id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.transfers ALTER COLUMN id SET DEFAULT nextval('public.transfers_id_seq'::regclass);


--
-- TOC entry 3415 (class 2604 OID 16401)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 3431 (class 2604 OID 16568)
-- Name: visits id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.visits ALTER COLUMN id SET DEFAULT nextval('public.visits_id_seq'::regclass);


--
-- TOC entry 3445 (class 2604 OID 16684)
-- Name: voices id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.voices ALTER COLUMN id SET DEFAULT nextval('public.voices_id_seq'::regclass);


--
-- TOC entry 3444 (class 2604 OID 16670)
-- Name: vote_options id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.vote_options ALTER COLUMN id SET DEFAULT nextval('public.vote_options_id_seq'::regclass);


--
-- TOC entry 3442 (class 2604 OID 16660)
-- Name: votes id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.votes ALTER COLUMN id SET DEFAULT nextval('public.votes_id_seq'::regclass);


--
-- TOC entry 3425 (class 2604 OID 16517)
-- Name: word_translations id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.word_translations ALTER COLUMN id SET DEFAULT nextval('public.word_translations_id_seq'::regclass);


--
-- TOC entry 3424 (class 2604 OID 16505)
-- Name: words id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.words ALTER COLUMN id SET DEFAULT nextval('public.words_id_seq'::regclass);


--
-- TOC entry 3518 (class 2606 OID 16727)
-- Name: authors authors_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_pkey PRIMARY KEY (id);


--
-- TOC entry 3504 (class 2606 OID 16602)
-- Name: available_languages available_languages_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.available_languages
    ADD CONSTRAINT available_languages_pkey PRIMARY KEY (id);


--
-- TOC entry 3520 (class 2606 OID 16734)
-- Name: books books_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_pkey PRIMARY KEY (id);


--
-- TOC entry 3468 (class 2606 OID 16436)
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- TOC entry 3465 (class 2606 OID 16428)
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- TOC entry 3522 (class 2606 OID 16753)
-- Name: chapters chapters_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chapters
    ADD CONSTRAINT chapters_pkey PRIMARY KEY (id);


--
-- TOC entry 3516 (class 2606 OID 16706)
-- Name: comments comments_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_pkey PRIMARY KEY (id);


--
-- TOC entry 3494 (class 2606 OID 16538)
-- Name: courses courses_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.courses
    ADD CONSTRAINT courses_pkey PRIMARY KEY (id);


--
-- TOC entry 3500 (class 2606 OID 16581)
-- Name: error_logs error_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.error_logs
    ADD CONSTRAINT error_logs_pkey PRIMARY KEY (id);


--
-- TOC entry 3476 (class 2606 OID 16464)
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 3478 (class 2606 OID 16467)
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- TOC entry 3473 (class 2606 OID 16454)
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- TOC entry 3470 (class 2606 OID 16446)
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 3486 (class 2606 OID 16489)
-- Name: languages languages_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.languages
    ADD CONSTRAINT languages_pkey PRIMARY KEY (id);


--
-- TOC entry 3454 (class 2606 OID 16396)
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 3458 (class 2606 OID 16412)
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- TOC entry 3481 (class 2606 OID 16476)
-- Name: personal_access_tokens personal_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id);


--
-- TOC entry 3483 (class 2606 OID 16479)
-- Name: personal_access_tokens personal_access_tokens_token_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_token_unique UNIQUE (token);


--
-- TOC entry 3502 (class 2606 OID 16590)
-- Name: posts posts_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_pkey PRIMARY KEY (id);


--
-- TOC entry 3508 (class 2606 OID 16645)
-- Name: reactions reactions_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.reactions
    ADD CONSTRAINT reactions_pkey PRIMARY KEY (id);


--
-- TOC entry 3526 (class 2606 OID 16779)
-- Name: rules rules_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.rules
    ADD CONSTRAINT rules_pkey PRIMARY KEY (id);


--
-- TOC entry 3461 (class 2606 OID 16419)
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- TOC entry 3506 (class 2606 OID 16630)
-- Name: suggestions suggestions_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.suggestions
    ADD CONSTRAINT suggestions_pkey PRIMARY KEY (id);


--
-- TOC entry 3496 (class 2606 OID 16558)
-- Name: tokens tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.tokens
    ADD CONSTRAINT tokens_pkey PRIMARY KEY (id);


--
-- TOC entry 3524 (class 2606 OID 16765)
-- Name: transfers transfers_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.transfers
    ADD CONSTRAINT transfers_pkey PRIMARY KEY (id);


--
-- TOC entry 3456 (class 2606 OID 16405)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 3498 (class 2606 OID 16572)
-- Name: visits visits_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.visits
    ADD CONSTRAINT visits_pkey PRIMARY KEY (id);


--
-- TOC entry 3514 (class 2606 OID 16686)
-- Name: voices voices_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.voices
    ADD CONSTRAINT voices_pkey PRIMARY KEY (id);


--
-- TOC entry 3512 (class 2606 OID 16674)
-- Name: vote_options vote_options_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.vote_options
    ADD CONSTRAINT vote_options_pkey PRIMARY KEY (id);


--
-- TOC entry 3510 (class 2606 OID 16665)
-- Name: votes votes_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.votes
    ADD CONSTRAINT votes_pkey PRIMARY KEY (id);


--
-- TOC entry 3491 (class 2606 OID 16519)
-- Name: word_translations word_translations_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.word_translations
    ADD CONSTRAINT word_translations_pkey PRIMARY KEY (id);


--
-- TOC entry 3489 (class 2606 OID 16507)
-- Name: words words_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.words
    ADD CONSTRAINT words_pkey PRIMARY KEY (id);


--
-- TOC entry 3463 (class 1259 OID 16429)
-- Name: cache_expiration_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX cache_expiration_index ON public.cache USING btree (expiration);


--
-- TOC entry 3466 (class 1259 OID 16437)
-- Name: cache_locks_expiration_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX cache_locks_expiration_index ON public.cache_locks USING btree (expiration);


--
-- TOC entry 3474 (class 1259 OID 16465)
-- Name: failed_jobs_connection_queue_failed_at_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX failed_jobs_connection_queue_failed_at_index ON public.failed_jobs USING btree (connection, queue, failed_at);


--
-- TOC entry 3471 (class 1259 OID 16447)
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- TOC entry 3479 (class 1259 OID 16480)
-- Name: personal_access_tokens_expires_at_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX personal_access_tokens_expires_at_index ON public.personal_access_tokens USING btree (expires_at);


--
-- TOC entry 3484 (class 1259 OID 16477)
-- Name: personal_access_tokens_tokenable_type_tokenable_id_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX personal_access_tokens_tokenable_type_tokenable_id_index ON public.personal_access_tokens USING btree (tokenable_type, tokenable_id);


--
-- TOC entry 3459 (class 1259 OID 16421)
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- TOC entry 3462 (class 1259 OID 16420)
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- TOC entry 3492 (class 1259 OID 16720)
-- Name: word_translations_target_language_id_word_id_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX word_translations_target_language_id_word_id_index ON public.word_translations USING btree (target_language_id, word_id);


--
-- TOC entry 3487 (class 1259 OID 16719)
-- Name: words_language_id_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX words_language_id_index ON public.words USING btree (language_id);


--
-- TOC entry 3537 (class 2606 OID 16603)
-- Name: available_languages available_languages_base_language_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.available_languages
    ADD CONSTRAINT available_languages_base_language_id_foreign FOREIGN KEY (base_language_id) REFERENCES public.languages(id);


--
-- TOC entry 3538 (class 2606 OID 16608)
-- Name: available_languages available_languages_target_language_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.available_languages
    ADD CONSTRAINT available_languages_target_language_id_foreign FOREIGN KEY (target_language_id) REFERENCES public.languages(id);


--
-- TOC entry 3547 (class 2606 OID 16735)
-- Name: books books_author_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_author_id_foreign FOREIGN KEY (author_id) REFERENCES public.authors(id);


--
-- TOC entry 3548 (class 2606 OID 16740)
-- Name: books books_language_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_language_id_foreign FOREIGN KEY (language_id) REFERENCES public.languages(id);


--
-- TOC entry 3549 (class 2606 OID 16766)
-- Name: books books_translate_language_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_translate_language_id_foreign FOREIGN KEY (translate_language_id) REFERENCES public.languages(id);


--
-- TOC entry 3550 (class 2606 OID 16754)
-- Name: chapters chapters_book_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chapters
    ADD CONSTRAINT chapters_book_id_foreign FOREIGN KEY (book_id) REFERENCES public.books(id);


--
-- TOC entry 3545 (class 2606 OID 16707)
-- Name: comments comments_post_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_post_id_foreign FOREIGN KEY (post_id) REFERENCES public.posts(id);


--
-- TOC entry 3546 (class 2606 OID 16712)
-- Name: comments comments_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 3532 (class 2606 OID 16544)
-- Name: courses courses_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.courses
    ADD CONSTRAINT courses_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 3533 (class 2606 OID 16539)
-- Name: courses courses_word_translation_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.courses
    ADD CONSTRAINT courses_word_translation_id_foreign FOREIGN KEY (word_translation_id) REFERENCES public.word_translations(id);


--
-- TOC entry 3535 (class 2606 OID 16591)
-- Name: posts posts_language_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_language_id_foreign FOREIGN KEY (language_id) REFERENCES public.languages(id);


--
-- TOC entry 3536 (class 2606 OID 16614)
-- Name: posts posts_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 3540 (class 2606 OID 16651)
-- Name: reactions reactions_post_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.reactions
    ADD CONSTRAINT reactions_post_id_foreign FOREIGN KEY (post_id) REFERENCES public.posts(id);


--
-- TOC entry 3541 (class 2606 OID 16646)
-- Name: reactions reactions_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.reactions
    ADD CONSTRAINT reactions_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 3551 (class 2606 OID 16780)
-- Name: rules rules_language_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.rules
    ADD CONSTRAINT rules_language_id_foreign FOREIGN KEY (language_id) REFERENCES public.languages(id);


--
-- TOC entry 3552 (class 2606 OID 16785)
-- Name: rules rules_target_language_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.rules
    ADD CONSTRAINT rules_target_language_id_foreign FOREIGN KEY (target_language_id) REFERENCES public.languages(id);


--
-- TOC entry 3539 (class 2606 OID 16631)
-- Name: suggestions suggestions_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.suggestions
    ADD CONSTRAINT suggestions_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 3534 (class 2606 OID 16559)
-- Name: tokens tokens_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.tokens
    ADD CONSTRAINT tokens_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 3527 (class 2606 OID 16490)
-- Name: users users_base_language_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_base_language_id_foreign FOREIGN KEY (base_language_id) REFERENCES public.languages(id);


--
-- TOC entry 3528 (class 2606 OID 16495)
-- Name: users users_target_language_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_target_language_id_foreign FOREIGN KEY (target_language_id) REFERENCES public.languages(id);


--
-- TOC entry 3543 (class 2606 OID 16687)
-- Name: voices voices_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.voices
    ADD CONSTRAINT voices_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 3544 (class 2606 OID 16692)
-- Name: voices voices_vote_option_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.voices
    ADD CONSTRAINT voices_vote_option_id_foreign FOREIGN KEY (vote_option_id) REFERENCES public.vote_options(id);


--
-- TOC entry 3542 (class 2606 OID 16675)
-- Name: vote_options vote_options_vote_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.vote_options
    ADD CONSTRAINT vote_options_vote_id_foreign FOREIGN KEY (vote_id) REFERENCES public.votes(id);


--
-- TOC entry 3530 (class 2606 OID 16525)
-- Name: word_translations word_translations_target_language_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.word_translations
    ADD CONSTRAINT word_translations_target_language_id_foreign FOREIGN KEY (target_language_id) REFERENCES public.languages(id);


--
-- TOC entry 3531 (class 2606 OID 16520)
-- Name: word_translations word_translations_word_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.word_translations
    ADD CONSTRAINT word_translations_word_id_foreign FOREIGN KEY (word_id) REFERENCES public.words(id);


--
-- TOC entry 3529 (class 2606 OID 16508)
-- Name: words words_language_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.words
    ADD CONSTRAINT words_language_id_foreign FOREIGN KEY (language_id) REFERENCES public.languages(id);


-- Completed on 2026-12-24 12:57:32

--
-- PostgreSQL database dump complete
--
