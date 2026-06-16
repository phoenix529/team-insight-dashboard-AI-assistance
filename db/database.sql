--
-- PostgreSQL database dump
--

\restrict SPz0fokHlfvh5a9ghhnJDp5BmF80i3mtEy3rcuSQFfgWnchJSKHTDgQRGZUE0XH

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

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
-- Name: agent_tasks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.agent_tasks (
    id bigint NOT NULL,
    agent_id bigint NOT NULL,
    title character varying(255) NOT NULL,
    status character varying(255) NOT NULL,
    completed_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT agent_tasks_status_check CHECK (((status)::text = ANY ((ARRAY['completed'::character varying, 'pending'::character varying, 'failed'::character varying])::text[])))
);


--
-- Name: agent_tasks_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.agent_tasks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: agent_tasks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.agent_tasks_id_seq OWNED BY public.agent_tasks.id;


--
-- Name: agents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.agents (
    id bigint NOT NULL,
    team_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    status character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    role character varying(255),
    CONSTRAINT agents_status_check CHECK (((status)::text = ANY ((ARRAY['online'::character varying, 'idle'::character varying, 'offline'::character varying])::text[])))
);


--
-- Name: agents_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.agents_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: agents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.agents_id_seq OWNED BY public.agents.id;


--
-- Name: cache; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration bigint NOT NULL
);


--
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration bigint NOT NULL
);


--
-- Name: courses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.courses (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    total_lessons integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: courses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.courses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: courses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.courses_id_seq OWNED BY public.courses.id;


--
-- Name: enrollments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.enrollments (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    course_id bigint NOT NULL,
    completed_lessons integer DEFAULT 0 NOT NULL,
    completion_pct numeric(5,2) DEFAULT '0'::numeric NOT NULL,
    completed_at timestamp(0) without time zone,
    due_date date,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    hours_spent numeric(6,2) DEFAULT '0'::numeric NOT NULL
);


--
-- Name: enrollments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.enrollments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: enrollments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.enrollments_id_seq OWNED BY public.enrollments.id;


--
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- Name: job_batches; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: jobs; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- Name: learning_activities; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.learning_activities (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    type character varying(255) NOT NULL,
    duration_minutes integer DEFAULT 0 NOT NULL,
    occurred_at timestamp(0) without time zone NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT learning_activities_type_check CHECK (((type)::text = ANY ((ARRAY['course_started'::character varying, 'lesson_completed'::character varying, 'assessment_submitted'::character varying, 'session'::character varying])::text[])))
);


--
-- Name: learning_activities_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.learning_activities_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: learning_activities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.learning_activities_id_seq OWNED BY public.learning_activities.id;


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


--
-- Name: personal_access_tokens; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.personal_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.personal_access_tokens_id_seq OWNED BY public.personal_access_tokens.id;


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


--
-- Name: skill_assessments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.skill_assessments (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    skill_id bigint NOT NULL,
    score integer NOT NULL,
    assessed_at timestamp(0) without time zone NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: skill_assessments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.skill_assessments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: skill_assessments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.skill_assessments_id_seq OWNED BY public.skill_assessments.id;


--
-- Name: skills; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.skills (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: skills_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.skills_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: skills_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.skills_id_seq OWNED BY public.skills.id;


--
-- Name: teams; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.teams (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: teams_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.teams_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: teams_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.teams_id_seq OWNED BY public.teams.id;


--
-- Name: user_preferences; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_preferences (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    widget character varying(255) NOT NULL,
    view_type character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


--
-- Name: user_preferences_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.user_preferences_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_preferences_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.user_preferences_id_seq OWNED BY public.user_preferences.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    email_verified_at timestamp(0) without time zone,
    password character varying(255) NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    team_id bigint,
    role character varying(255) DEFAULT 'member'::character varying NOT NULL,
    title character varying(255),
    status character varying(255) DEFAULT 'offline'::character varying NOT NULL,
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['manager'::character varying, 'member'::character varying])::text[]))),
    CONSTRAINT users_status_check CHECK (((status)::text = ANY ((ARRAY['online'::character varying, 'idle'::character varying, 'offline'::character varying])::text[])))
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: agent_tasks id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agent_tasks ALTER COLUMN id SET DEFAULT nextval('public.agent_tasks_id_seq'::regclass);


--
-- Name: agents id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agents ALTER COLUMN id SET DEFAULT nextval('public.agents_id_seq'::regclass);


--
-- Name: courses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.courses ALTER COLUMN id SET DEFAULT nextval('public.courses_id_seq'::regclass);


--
-- Name: enrollments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrollments ALTER COLUMN id SET DEFAULT nextval('public.enrollments_id_seq'::regclass);


--
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- Name: learning_activities id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.learning_activities ALTER COLUMN id SET DEFAULT nextval('public.learning_activities_id_seq'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: personal_access_tokens id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.personal_access_tokens_id_seq'::regclass);


--
-- Name: skill_assessments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.skill_assessments ALTER COLUMN id SET DEFAULT nextval('public.skill_assessments_id_seq'::regclass);


--
-- Name: skills id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.skills ALTER COLUMN id SET DEFAULT nextval('public.skills_id_seq'::regclass);


--
-- Name: teams id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teams ALTER COLUMN id SET DEFAULT nextval('public.teams_id_seq'::regclass);


--
-- Name: user_preferences id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_preferences ALTER COLUMN id SET DEFAULT nextval('public.user_preferences_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: agent_tasks; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.agent_tasks (id, agent_id, title, status, completed_at, created_at, updated_at) FROM stdin;
1	1	Eveniet dolorem exercitationem.	completed	2026-05-28 14:10:31	2026-05-28 14:10:31	2026-05-28 14:10:31
2	1	Sequi aut voluptatem sed molestias.	completed	2025-12-30 14:10:31	2025-12-30 14:10:31	2025-12-30 14:10:31
3	1	Sit unde placeat possimus.	completed	2026-03-13 14:10:31	2026-03-13 14:10:31	2026-03-13 14:10:31
4	1	Ut dolore a unde at ab.	completed	2026-05-08 14:10:31	2026-05-08 14:10:31	2026-05-08 14:10:31
5	1	Aut nam quos.	completed	2026-03-29 14:10:31	2026-03-29 14:10:31	2026-03-29 14:10:31
6	1	Cum quam pariatur et.	completed	2026-04-17 14:10:31	2026-04-17 14:10:31	2026-04-17 14:10:31
7	1	Consequuntur et illum.	completed	2026-03-21 14:10:31	2026-03-21 14:10:31	2026-03-21 14:10:31
8	1	Consequatur ab odit est eos autem.	completed	2025-12-18 14:10:31	2025-12-18 14:10:31	2025-12-18 14:10:31
9	1	Labore ea eos beatae ipsum.	completed	2025-12-13 14:10:31	2025-12-13 14:10:31	2025-12-13 14:10:31
10	1	Voluptas est sint fugit non.	pending	\N	2026-02-06 14:10:31	2026-02-06 14:10:31
11	1	Aut veritatis officia et.	completed	2026-02-09 14:10:31	2026-02-09 14:10:31	2026-02-09 14:10:31
12	1	Eos soluta voluptas sint facere.	completed	2026-05-28 14:10:31	2026-05-28 14:10:31	2026-05-28 14:10:31
13	1	Dolores in placeat magni.	completed	2026-04-06 14:10:31	2026-04-06 14:10:31	2026-04-06 14:10:31
14	1	Quis aut eum labore laborum.	completed	2026-02-03 14:10:31	2026-02-03 14:10:31	2026-02-03 14:10:31
15	1	Eligendi facere autem non.	failed	\N	2026-03-21 14:10:31	2026-03-21 14:10:31
16	1	Dolore maxime hic.	completed	2026-03-26 14:10:31	2026-03-26 14:10:31	2026-03-26 14:10:31
17	1	Optio alias pariatur reiciendis.	completed	2026-03-04 14:10:31	2026-03-04 14:10:31	2026-03-04 14:10:31
18	1	Velit quidem blanditiis fuga qui.	failed	\N	2026-04-27 14:10:31	2026-04-27 14:10:31
19	1	Eveniet ab soluta inventore quas.	completed	2026-04-01 14:10:31	2026-04-01 14:10:31	2026-04-01 14:10:31
20	1	Omnis eum et veniam minima.	completed	2026-01-21 14:10:31	2026-01-21 14:10:31	2026-01-21 14:10:31
21	1	Explicabo totam et.	completed	2026-01-22 14:10:31	2026-01-22 14:10:31	2026-01-22 14:10:31
22	1	Ut voluptatem animi autem ratione.	completed	2026-06-07 14:10:31	2026-06-07 14:10:31	2026-06-07 14:10:31
23	1	Sit distinctio vel rerum asperiores voluptates.	completed	2026-03-28 14:10:31	2026-03-28 14:10:31	2026-03-28 14:10:31
24	1	Eaque aut architecto qui quo et.	completed	2025-12-20 14:10:31	2025-12-20 14:10:31	2025-12-20 14:10:31
25	1	Alias sit animi et.	completed	2026-02-17 14:10:31	2026-02-17 14:10:31	2026-02-17 14:10:31
26	1	Dolor et dolorem dicta.	completed	2025-12-24 14:10:31	2025-12-24 14:10:31	2025-12-24 14:10:31
27	1	Aut laborum sunt.	completed	2026-04-07 14:10:31	2026-04-07 14:10:31	2026-04-07 14:10:31
28	1	Inventore deleniti libero.	completed	2026-01-17 14:10:31	2026-01-17 14:10:31	2026-01-17 14:10:31
29	1	Architecto vel qui voluptate.	completed	2026-01-02 14:10:31	2026-01-02 14:10:31	2026-01-02 14:10:31
30	1	Quidem nihil repellendus.	completed	2025-12-18 14:10:31	2025-12-18 14:10:31	2025-12-18 14:10:31
31	1	Aut et ut ut omnis id.	failed	\N	2026-01-27 14:10:31	2026-01-27 14:10:31
32	1	Ut quod facere impedit.	completed	2026-03-14 14:10:31	2026-03-14 14:10:31	2026-03-14 14:10:31
33	1	In harum neque aut laboriosam.	completed	2026-01-21 14:10:31	2026-01-21 14:10:31	2026-01-21 14:10:31
34	1	Aut sequi quo.	completed	2026-04-29 14:10:31	2026-04-29 14:10:31	2026-04-29 14:10:31
35	1	Sit atque non et.	completed	2025-12-25 14:10:31	2025-12-25 14:10:31	2025-12-25 14:10:31
36	1	Sed nesciunt amet maxime est iste.	completed	2026-04-07 14:10:31	2026-04-07 14:10:31	2026-04-07 14:10:31
37	1	Neque numquam dolores omnis.	completed	2026-03-16 14:10:31	2026-03-16 14:10:31	2026-03-16 14:10:31
38	1	Qui omnis atque facilis laudantium.	completed	2026-02-05 14:10:31	2026-02-05 14:10:31	2026-02-05 14:10:31
39	1	Dignissimos eos nisi vero.	completed	2026-05-30 14:10:31	2026-05-30 14:10:31	2026-05-30 14:10:31
40	1	Vel officia sit.	completed	2025-12-21 14:10:31	2025-12-21 14:10:31	2025-12-21 14:10:31
41	1	Alias a est labore.	completed	2026-03-12 14:10:31	2026-03-12 14:10:31	2026-03-12 14:10:31
42	1	Qui exercitationem blanditiis sed.	completed	2026-01-22 14:10:31	2026-01-22 14:10:31	2026-01-22 14:10:31
43	1	Quo et aliquam ipsum.	completed	2025-12-23 14:10:31	2025-12-23 14:10:31	2025-12-23 14:10:31
44	1	Asperiores vel cumque iusto atque id.	completed	2025-12-30 14:10:31	2025-12-30 14:10:31	2025-12-30 14:10:31
45	1	Aut architecto earum est.	completed	2026-03-16 14:10:31	2026-03-16 14:10:31	2026-03-16 14:10:31
46	1	Magnam sed quis soluta perspiciatis.	failed	\N	2026-04-11 14:10:31	2026-04-11 14:10:31
47	1	Saepe ducimus consectetur pariatur expedita.	completed	2026-01-15 14:10:31	2026-01-15 14:10:31	2026-01-15 14:10:31
48	1	Voluptatem consequatur quia.	completed	2026-03-29 14:10:31	2026-03-29 14:10:31	2026-03-29 14:10:31
49	1	Tempore eum consectetur.	pending	\N	2026-03-30 14:10:31	2026-03-30 14:10:31
50	1	Voluptates ut accusantium minima.	completed	2026-01-13 14:10:31	2026-01-13 14:10:31	2026-01-13 14:10:31
51	1	Id iste ut aut ut quia.	pending	\N	2026-05-15 14:10:31	2026-05-15 14:10:31
52	1	At animi omnis iusto.	completed	2026-02-06 14:10:31	2026-02-06 14:10:31	2026-02-06 14:10:31
53	1	Et delectus doloremque assumenda.	completed	2026-01-03 14:10:31	2026-01-03 14:10:31	2026-01-03 14:10:31
54	1	Exercitationem cupiditate ut consectetur eos.	completed	2026-02-28 14:10:31	2026-02-28 14:10:31	2026-02-28 14:10:31
55	1	Et voluptatum porro.	completed	2026-01-15 14:10:31	2026-01-15 14:10:31	2026-01-15 14:10:31
56	1	Amet voluptatem aliquid natus explicabo.	pending	\N	2025-12-23 14:10:31	2025-12-23 14:10:31
57	1	Voluptatem esse ullam illum harum.	pending	\N	2026-02-12 14:10:31	2026-02-12 14:10:31
58	1	Ea consequatur ut dolor.	failed	\N	2026-04-15 14:10:31	2026-04-15 14:10:31
59	1	Eaque qui ratione sed minima.	completed	2026-02-13 14:10:31	2026-02-13 14:10:31	2026-02-13 14:10:31
60	1	Quo porro doloribus et quia.	completed	2025-12-20 14:10:31	2025-12-20 14:10:31	2025-12-20 14:10:31
61	1	Voluptatem est et cum.	completed	2026-02-16 14:10:31	2026-02-16 14:10:31	2026-02-16 14:10:31
62	1	Sit vel hic ab adipisci sunt.	completed	2026-04-26 14:10:31	2026-04-26 14:10:31	2026-04-26 14:10:31
63	1	Odit est voluptatem quos fugiat.	pending	\N	2026-02-23 14:10:31	2026-02-23 14:10:31
64	1	Eum laudantium praesentium.	completed	2026-01-05 14:10:31	2026-01-05 14:10:31	2026-01-05 14:10:31
65	1	Pariatur deleniti quia eveniet.	pending	\N	2026-02-05 14:10:31	2026-02-05 14:10:31
66	1	Accusantium accusantium neque.	completed	2026-04-07 14:10:31	2026-04-07 14:10:31	2026-04-07 14:10:31
67	1	Voluptate dolores ut aliquid et rem.	pending	\N	2026-03-21 14:10:31	2026-03-21 14:10:31
68	1	Ad earum qui voluptatem.	completed	2026-01-29 14:10:31	2026-01-29 14:10:31	2026-01-29 14:10:31
69	1	Eos sit quis voluptas est.	completed	2026-06-05 14:10:31	2026-06-05 14:10:31	2026-06-05 14:10:31
70	1	Dolorem distinctio placeat laudantium ut.	completed	2026-06-08 14:10:31	2026-06-08 14:10:31	2026-06-08 14:10:31
71	1	Architecto culpa saepe eveniet culpa.	completed	2025-12-23 14:10:31	2025-12-23 14:10:31	2025-12-23 14:10:31
72	1	Totam rerum sed.	pending	\N	2026-01-20 14:10:31	2026-01-20 14:10:31
73	1	Est et sunt consequuntur ratione.	completed	2026-01-31 14:10:31	2026-01-31 14:10:31	2026-01-31 14:10:31
74	1	Vel voluptas nihil nisi.	completed	2025-12-25 14:10:31	2025-12-25 14:10:31	2025-12-25 14:10:31
75	1	Provident ab quis officia excepturi.	completed	2026-06-10 14:10:31	2026-06-10 14:10:31	2026-06-10 14:10:31
76	1	Et cum et eos.	completed	2026-04-16 14:10:31	2026-04-16 14:10:31	2026-04-16 14:10:31
77	1	Expedita illo nihil magni nemo.	completed	2026-01-14 14:10:31	2026-01-14 14:10:31	2026-01-14 14:10:31
78	1	Qui sint omnis veritatis nisi qui.	completed	2026-04-12 14:10:31	2026-04-12 14:10:31	2026-04-12 14:10:31
79	1	Et labore et labore.	completed	2026-01-14 14:10:31	2026-01-14 14:10:31	2026-01-14 14:10:31
80	1	Est provident consectetur necessitatibus qui.	completed	2026-04-27 14:10:31	2026-04-27 14:10:31	2026-04-27 14:10:31
81	1	Optio quia reprehenderit veritatis nesciunt.	completed	2026-02-05 14:10:31	2026-02-05 14:10:31	2026-02-05 14:10:31
82	1	Accusamus veniam quo odit.	completed	2025-12-29 14:10:31	2025-12-29 14:10:31	2025-12-29 14:10:31
83	1	Ea aperiam tempore suscipit.	completed	2026-03-23 14:10:31	2026-03-23 14:10:31	2026-03-23 14:10:31
84	1	Natus at voluptas qui.	pending	\N	2026-03-26 14:10:31	2026-03-26 14:10:31
85	1	Animi expedita ex omnis et.	completed	2026-03-25 14:10:31	2026-03-25 14:10:31	2026-03-25 14:10:31
86	1	Totam consequatur ut voluptatibus consectetur.	completed	2026-02-22 14:10:31	2026-02-22 14:10:31	2026-02-22 14:10:31
87	1	Voluptatem et sit.	completed	2026-05-28 14:10:31	2026-05-28 14:10:31	2026-05-28 14:10:31
88	1	Repellat quaerat amet odit sint.	completed	2026-06-01 14:10:31	2026-06-01 14:10:31	2026-06-01 14:10:31
89	1	Rerum ea atque aut necessitatibus vel.	completed	2026-02-06 14:10:31	2026-02-06 14:10:31	2026-02-06 14:10:31
90	1	Ad architecto dolorem et voluptatum.	failed	\N	2026-04-09 14:10:31	2026-04-09 14:10:31
91	1	Quae non vitae.	completed	2026-04-14 14:10:31	2026-04-14 14:10:31	2026-04-14 14:10:31
92	1	Qui inventore quia officiis libero exercitationem.	failed	\N	2026-05-03 14:10:31	2026-05-03 14:10:31
93	1	Qui qui aperiam sed.	pending	\N	2026-04-25 14:10:31	2026-04-25 14:10:31
94	1	Qui dolorem ad dolores et.	completed	2026-03-20 14:10:31	2026-03-20 14:10:31	2026-03-20 14:10:31
95	2	Quaerat eum et modi aut delectus.	completed	2026-01-24 14:10:31	2026-01-24 14:10:31	2026-01-24 14:10:31
96	2	Occaecati nobis tempora pariatur est.	failed	\N	2026-05-04 14:10:31	2026-05-04 14:10:31
97	2	Saepe quod numquam.	completed	2026-05-12 14:10:31	2026-05-12 14:10:31	2026-05-12 14:10:31
98	2	Non in quam optio.	completed	2025-12-21 14:10:31	2025-12-21 14:10:31	2025-12-21 14:10:31
99	2	Aut quia suscipit consequuntur ut.	pending	\N	2026-03-01 14:10:31	2026-03-01 14:10:31
100	2	Nulla aperiam culpa est hic.	completed	2026-05-22 14:10:31	2026-05-22 14:10:31	2026-05-22 14:10:31
101	2	Eligendi excepturi esse ea.	completed	2025-12-30 14:10:31	2025-12-30 14:10:31	2025-12-30 14:10:31
102	2	Quos tenetur veritatis sed fuga commodi.	completed	2026-05-27 14:10:31	2026-05-27 14:10:31	2026-05-27 14:10:31
103	2	Optio esse amet temporibus ipsam quis.	completed	2026-01-31 14:10:31	2026-01-31 14:10:31	2026-01-31 14:10:31
104	2	Esse doloremque rem.	completed	2026-05-11 14:10:31	2026-05-11 14:10:31	2026-05-11 14:10:31
105	2	Quis voluptas necessitatibus aliquam molestiae ut.	completed	2026-01-17 14:10:31	2026-01-17 14:10:31	2026-01-17 14:10:31
106	2	Eius eveniet ducimus distinctio qui.	completed	2025-12-27 14:10:31	2025-12-27 14:10:31	2025-12-27 14:10:31
107	2	Delectus illo voluptas.	completed	2026-03-17 14:10:31	2026-03-17 14:10:31	2026-03-17 14:10:31
108	2	Dolor aut qui dolorem impedit accusamus.	completed	2026-01-01 14:10:31	2026-01-01 14:10:31	2026-01-01 14:10:31
109	2	Repellat repellendus qui eos eligendi illum.	completed	2026-04-09 14:10:31	2026-04-09 14:10:31	2026-04-09 14:10:31
110	2	Nihil praesentium qui voluptas.	completed	2026-05-14 14:10:31	2026-05-14 14:10:31	2026-05-14 14:10:31
111	2	Quidem velit tempora tempore.	failed	\N	2026-02-27 14:10:31	2026-02-27 14:10:31
112	2	Ut sit ea molestiae.	completed	2026-06-06 14:10:31	2026-06-06 14:10:31	2026-06-06 14:10:31
113	2	Hic impedit quia ipsam.	completed	2026-03-08 14:10:31	2026-03-08 14:10:31	2026-03-08 14:10:31
114	2	Necessitatibus quam vero voluptatibus est.	pending	\N	2025-12-28 14:10:31	2025-12-28 14:10:31
115	2	Rerum est et.	failed	\N	2025-12-24 14:10:31	2025-12-24 14:10:31
116	2	Explicabo inventore possimus neque nam deserunt.	completed	2026-02-18 14:10:31	2026-02-18 14:10:31	2026-02-18 14:10:31
117	2	Et est totam aut.	completed	2026-04-03 14:10:31	2026-04-03 14:10:31	2026-04-03 14:10:31
118	2	Omnis veniam architecto deleniti dolorem minima.	pending	\N	2026-04-09 14:10:31	2026-04-09 14:10:31
119	2	Quidem praesentium libero voluptate.	completed	2026-04-08 14:10:31	2026-04-08 14:10:31	2026-04-08 14:10:31
120	2	Et ex non ea.	failed	\N	2026-05-30 14:10:31	2026-05-30 14:10:31
121	2	Cumque natus culpa nesciunt enim.	completed	2025-12-26 14:10:31	2025-12-26 14:10:31	2025-12-26 14:10:31
122	2	Ullam natus reiciendis hic non praesentium.	completed	2025-12-17 14:10:31	2025-12-17 14:10:31	2025-12-17 14:10:31
123	2	Repudiandae voluptatem voluptas suscipit.	completed	2026-03-15 14:10:31	2026-03-15 14:10:31	2026-03-15 14:10:31
124	2	Itaque rem minima corporis voluptas.	completed	2026-04-14 14:10:31	2026-04-14 14:10:31	2026-04-14 14:10:31
125	2	Dolores cum sint laboriosam.	failed	\N	2026-05-06 14:10:31	2026-05-06 14:10:31
126	2	Itaque sequi aliquam deserunt rem voluptatem.	completed	2025-12-18 14:10:31	2025-12-18 14:10:31	2025-12-18 14:10:31
127	2	Possimus temporibus dolores vitae eos quod.	completed	2026-04-14 14:10:31	2026-04-14 14:10:31	2026-04-14 14:10:31
128	2	Voluptatem at est.	completed	2026-01-14 14:10:31	2026-01-14 14:10:31	2026-01-14 14:10:31
129	2	Esse nisi eum sunt in.	failed	\N	2026-05-03 14:10:31	2026-05-03 14:10:31
130	2	In sit iusto sequi nemo.	failed	\N	2026-05-13 14:10:31	2026-05-13 14:10:31
131	2	Dolorem vero architecto alias sed.	pending	\N	2026-01-10 14:10:31	2026-01-10 14:10:31
132	2	Molestiae perferendis quia non perferendis.	completed	2026-02-23 14:10:31	2026-02-23 14:10:31	2026-02-23 14:10:31
133	2	Et officiis in corporis aliquam repudiandae.	completed	2026-03-16 14:10:31	2026-03-16 14:10:31	2026-03-16 14:10:31
134	2	Optio sed ratione aut.	completed	2026-05-03 14:10:31	2026-05-03 14:10:31	2026-05-03 14:10:31
135	2	Veniam et cupiditate incidunt iure iste.	completed	2026-03-27 14:10:31	2026-03-27 14:10:31	2026-03-27 14:10:31
136	2	Ea soluta labore quos et suscipit.	completed	2026-01-21 14:10:31	2026-01-21 14:10:31	2026-01-21 14:10:31
137	2	Officiis tempore impedit at nobis dolor.	pending	\N	2026-01-17 14:10:31	2026-01-17 14:10:31
138	2	Veniam architecto magni vero rerum dolorem.	completed	2026-03-26 14:10:31	2026-03-26 14:10:31	2026-03-26 14:10:31
139	2	Et ea autem quis necessitatibus.	pending	\N	2026-05-08 14:10:31	2026-05-08 14:10:31
140	2	Sed a magni odio cumque est.	completed	2026-01-04 14:10:31	2026-01-04 14:10:31	2026-01-04 14:10:31
141	2	Excepturi cumque ad distinctio nesciunt voluptas.	completed	2026-01-17 14:10:31	2026-01-17 14:10:31	2026-01-17 14:10:31
142	2	Laboriosam et aperiam.	completed	2026-01-15 14:10:31	2026-01-15 14:10:31	2026-01-15 14:10:31
143	2	Sit consectetur aspernatur iste blanditiis.	pending	\N	2026-04-01 14:10:31	2026-04-01 14:10:31
144	2	Autem nihil dolorem atque officiis.	completed	2026-01-29 14:10:31	2026-01-29 14:10:31	2026-01-29 14:10:31
145	2	Architecto repellat et voluptatem debitis.	completed	2026-04-23 14:10:31	2026-04-23 14:10:31	2026-04-23 14:10:31
146	2	Reiciendis modi voluptatibus ut et.	completed	2026-05-06 14:10:31	2026-05-06 14:10:31	2026-05-06 14:10:31
147	2	Sed nostrum nobis dolor.	completed	2026-01-07 14:10:31	2026-01-07 14:10:31	2026-01-07 14:10:31
148	2	Consequatur officia voluptatem.	completed	2026-03-20 14:10:31	2026-03-20 14:10:31	2026-03-20 14:10:31
149	2	Facilis excepturi consectetur ea.	failed	\N	2026-04-13 14:10:31	2026-04-13 14:10:31
150	2	Vero quisquam amet.	failed	\N	2026-05-06 14:10:31	2026-05-06 14:10:31
151	2	In expedita molestiae beatae.	completed	2026-02-06 14:10:31	2026-02-06 14:10:31	2026-02-06 14:10:31
152	2	Nulla non quasi eveniet.	completed	2026-05-15 14:10:31	2026-05-15 14:10:31	2026-05-15 14:10:31
153	2	Dicta in cum rem.	completed	2026-01-07 14:10:31	2026-01-07 14:10:31	2026-01-07 14:10:31
154	2	Quis cum necessitatibus ratione.	completed	2026-02-07 14:10:31	2026-02-07 14:10:31	2026-02-07 14:10:31
155	2	Est at suscipit sit.	pending	\N	2026-01-14 14:10:31	2026-01-14 14:10:31
156	2	Qui qui nam enim nisi.	completed	2026-04-03 14:10:31	2026-04-03 14:10:31	2026-04-03 14:10:31
157	2	Facilis odio itaque amet.	pending	\N	2026-03-11 14:10:31	2026-03-11 14:10:31
158	2	Et aut quibusdam nostrum ad.	completed	2025-12-29 14:10:31	2025-12-29 14:10:31	2025-12-29 14:10:31
159	2	Culpa omnis eligendi ea.	completed	2026-03-30 14:10:31	2026-03-30 14:10:31	2026-03-30 14:10:31
160	2	Aut est deleniti aspernatur.	completed	2026-02-09 14:10:31	2026-02-09 14:10:31	2026-02-09 14:10:31
161	2	Asperiores quibusdam praesentium.	failed	\N	2026-04-20 14:10:31	2026-04-20 14:10:31
162	2	Unde voluptate sint.	completed	2026-04-25 14:10:31	2026-04-25 14:10:31	2026-04-25 14:10:31
163	2	Veniam aliquid quia quia.	completed	2026-02-13 14:10:31	2026-02-13 14:10:31	2026-02-13 14:10:31
164	2	Voluptatibus aut pariatur eum aperiam.	completed	2026-01-10 14:10:31	2026-01-10 14:10:31	2026-01-10 14:10:31
165	2	Amet sunt harum natus dolor.	completed	2026-05-29 14:10:31	2026-05-29 14:10:31	2026-05-29 14:10:31
166	2	Aperiam velit illo nulla nisi.	failed	\N	2026-03-22 14:10:31	2026-03-22 14:10:31
167	2	Inventore quam non ab aut.	completed	2026-04-08 14:10:31	2026-04-08 14:10:31	2026-04-08 14:10:31
168	2	Modi omnis autem id ut maiores.	completed	2026-01-01 14:10:31	2026-01-01 14:10:31	2026-01-01 14:10:31
169	2	Labore distinctio veritatis iure commodi.	failed	\N	2026-02-12 14:10:31	2026-02-12 14:10:31
170	2	Et sed perspiciatis non consequatur.	completed	2026-04-12 14:10:31	2026-04-12 14:10:31	2026-04-12 14:10:31
171	2	Vel facere labore iure rem molestias.	completed	2026-01-07 14:10:31	2026-01-07 14:10:31	2026-01-07 14:10:31
172	2	Ipsa natus quod non.	completed	2026-03-09 14:10:31	2026-03-09 14:10:31	2026-03-09 14:10:31
173	2	Itaque impedit quia cum.	pending	\N	2026-03-30 14:10:31	2026-03-30 14:10:31
174	2	Dignissimos doloribus voluptate quod sed.	completed	2026-04-05 14:10:31	2026-04-05 14:10:31	2026-04-05 14:10:31
175	2	Incidunt sunt natus.	completed	2026-02-01 14:10:31	2026-02-01 14:10:31	2026-02-01 14:10:31
176	2	Provident nisi et dolor.	completed	2026-04-27 14:10:31	2026-04-27 14:10:31	2026-04-27 14:10:31
177	2	Animi tempora quis.	completed	2025-12-30 14:10:31	2025-12-30 14:10:31	2025-12-30 14:10:31
178	2	Et sapiente ut ex.	completed	2026-05-09 14:10:31	2026-05-09 14:10:31	2026-05-09 14:10:31
179	2	Assumenda quibusdam ullam labore.	failed	\N	2026-05-11 14:10:31	2026-05-11 14:10:31
180	2	Sit reiciendis labore qui.	completed	2026-01-11 14:10:31	2026-01-11 14:10:31	2026-01-11 14:10:31
181	3	Doloremque voluptate dicta veniam natus.	pending	\N	2026-02-08 14:10:31	2026-02-08 14:10:31
182	3	Voluptatibus omnis est enim.	completed	2026-02-08 14:10:31	2026-02-08 14:10:31	2026-02-08 14:10:31
183	3	Dignissimos labore voluptatum praesentium illo.	completed	2026-02-17 14:10:31	2026-02-17 14:10:31	2026-02-17 14:10:31
184	3	Harum non dolore aut eius quo.	failed	\N	2026-01-03 14:10:31	2026-01-03 14:10:31
185	3	Non voluptatem aut vero magnam.	completed	2026-01-20 14:10:31	2026-01-20 14:10:31	2026-01-20 14:10:31
186	3	Iure placeat nobis id.	completed	2026-06-10 14:10:31	2026-06-10 14:10:31	2026-06-10 14:10:31
187	3	Et ullam provident.	completed	2026-02-24 14:10:31	2026-02-24 14:10:31	2026-02-24 14:10:31
188	3	Libero deserunt possimus est.	failed	\N	2026-03-23 14:10:31	2026-03-23 14:10:31
189	3	Minus amet reiciendis ut dolore.	pending	\N	2026-05-27 14:10:31	2026-05-27 14:10:31
190	3	Facilis magnam explicabo voluptatibus dolor.	completed	2026-03-04 14:10:31	2026-03-04 14:10:31	2026-03-04 14:10:31
191	3	Ut aut et ea.	completed	2026-04-29 14:10:31	2026-04-29 14:10:31	2026-04-29 14:10:31
192	3	Eius nam dolorem sit eius.	completed	2026-04-09 14:10:31	2026-04-09 14:10:31	2026-04-09 14:10:31
193	3	Dolorem porro nihil sint et nihil.	failed	\N	2026-04-14 14:10:31	2026-04-14 14:10:31
194	3	Odit et mollitia non ipsam.	completed	2026-03-14 14:10:31	2026-03-14 14:10:31	2026-03-14 14:10:31
195	3	Sed nostrum officiis voluptatum.	completed	2026-01-24 14:10:31	2026-01-24 14:10:31	2026-01-24 14:10:31
196	3	Dignissimos inventore voluptatibus ut.	completed	2025-12-22 14:10:31	2025-12-22 14:10:31	2025-12-22 14:10:31
197	3	Molestiae harum vitae.	completed	2026-02-28 14:10:31	2026-02-28 14:10:31	2026-02-28 14:10:31
198	3	Ad dignissimos molestias.	completed	2026-06-03 14:10:31	2026-06-03 14:10:31	2026-06-03 14:10:31
199	3	Velit veritatis in est quos.	completed	2026-04-07 14:10:31	2026-04-07 14:10:31	2026-04-07 14:10:31
200	3	Consequatur esse et.	pending	\N	2026-02-09 14:10:31	2026-02-09 14:10:31
201	3	Repellat minus alias sapiente.	completed	2025-12-31 14:10:31	2025-12-31 14:10:31	2025-12-31 14:10:31
202	3	Illum error quisquam repellendus maiores quas.	completed	2025-12-21 14:10:31	2025-12-21 14:10:31	2025-12-21 14:10:31
203	3	Et aut quisquam ab.	completed	2026-01-05 14:10:31	2026-01-05 14:10:31	2026-01-05 14:10:31
204	3	Ut similique debitis laboriosam.	pending	\N	2026-04-02 14:10:31	2026-04-02 14:10:31
205	3	Assumenda ab ullam sit deserunt omnis.	completed	2026-03-23 14:10:31	2026-03-23 14:10:31	2026-03-23 14:10:31
206	3	Eveniet hic facere cumque voluptatem.	completed	2026-03-12 14:10:31	2026-03-12 14:10:31	2026-03-12 14:10:31
207	3	Minus minima vitae et.	completed	2026-05-16 14:10:31	2026-05-16 14:10:31	2026-05-16 14:10:31
208	3	Tenetur qui id consequuntur.	pending	\N	2026-02-03 14:10:31	2026-02-03 14:10:31
209	3	Cum laudantium deleniti rem.	completed	2026-03-20 14:10:31	2026-03-20 14:10:31	2026-03-20 14:10:31
210	3	Nihil enim commodi enim dolore.	completed	2026-03-23 14:10:31	2026-03-23 14:10:31	2026-03-23 14:10:31
211	3	Animi eius consequatur est qui et.	completed	2025-12-15 14:10:31	2025-12-15 14:10:31	2025-12-15 14:10:31
212	3	Et tempora atque iure et delectus.	completed	2025-12-31 14:10:31	2025-12-31 14:10:31	2025-12-31 14:10:31
213	3	Dolores omnis et eius.	completed	2026-03-21 14:10:31	2026-03-21 14:10:31	2026-03-21 14:10:31
214	3	Voluptates excepturi qui consequatur et sit.	failed	\N	2025-12-31 14:10:31	2025-12-31 14:10:31
215	3	Et vel harum repellendus.	completed	2026-04-30 14:10:31	2026-04-30 14:10:31	2026-04-30 14:10:31
216	3	Nam earum ut nisi.	completed	2026-02-13 14:10:31	2026-02-13 14:10:31	2026-02-13 14:10:31
217	3	Et delectus qui cum ab.	completed	2025-12-31 14:10:31	2025-12-31 14:10:31	2025-12-31 14:10:31
218	3	Beatae excepturi id repudiandae atque.	completed	2026-04-17 14:10:31	2026-04-17 14:10:31	2026-04-17 14:10:31
219	3	Suscipit numquam id inventore aspernatur.	completed	2026-05-19 14:10:31	2026-05-19 14:10:31	2026-05-19 14:10:31
220	3	Est optio iure.	completed	2026-04-24 14:10:31	2026-04-24 14:10:31	2026-04-24 14:10:31
221	3	Sequi omnis culpa placeat aperiam.	completed	2026-05-23 14:10:31	2026-05-23 14:10:31	2026-05-23 14:10:31
222	3	Odio quisquam et.	completed	2026-06-08 14:10:31	2026-06-08 14:10:31	2026-06-08 14:10:31
223	3	Nemo et eos.	completed	2026-05-02 14:10:31	2026-05-02 14:10:31	2026-05-02 14:10:31
224	3	Vel sequi ipsa aperiam dolorem aliquid.	completed	2026-04-26 14:10:31	2026-04-26 14:10:31	2026-04-26 14:10:31
225	3	Enim nostrum officiis sed excepturi velit.	completed	2026-02-19 14:10:31	2026-02-19 14:10:31	2026-02-19 14:10:31
226	3	Sed voluptatibus vel.	completed	2026-02-01 14:10:31	2026-02-01 14:10:31	2026-02-01 14:10:31
227	3	Ducimus nulla nisi sequi.	failed	\N	2026-04-20 14:10:31	2026-04-20 14:10:31
228	3	Sequi et dolorum consequatur.	completed	2026-01-07 14:10:31	2026-01-07 14:10:31	2026-01-07 14:10:31
229	3	Voluptate doloribus eum vitae est.	completed	2026-01-12 14:10:31	2026-01-12 14:10:31	2026-01-12 14:10:31
230	3	Aliquam mollitia et.	completed	2026-02-19 14:10:31	2026-02-19 14:10:31	2026-02-19 14:10:31
231	3	Accusantium cum necessitatibus dignissimos unde.	completed	2026-01-05 14:10:31	2026-01-05 14:10:31	2026-01-05 14:10:31
232	3	Maiores et non hic sit et.	pending	\N	2026-05-14 14:10:31	2026-05-14 14:10:31
233	3	Repudiandae magni est.	pending	\N	2026-04-24 14:10:31	2026-04-24 14:10:31
234	3	Labore ad distinctio sint fugiat.	completed	2026-04-20 14:10:31	2026-04-20 14:10:31	2026-04-20 14:10:31
235	3	Quibusdam in fugiat totam.	completed	2026-01-14 14:10:31	2026-01-14 14:10:31	2026-01-14 14:10:31
236	3	Numquam voluptatem illum voluptatem error.	pending	\N	2026-01-03 14:10:31	2026-01-03 14:10:31
237	3	Assumenda sapiente autem quibusdam.	completed	2025-12-17 14:10:31	2025-12-17 14:10:31	2025-12-17 14:10:31
238	3	Aut quo natus qui.	completed	2026-03-14 14:10:31	2026-03-14 14:10:31	2026-03-14 14:10:31
239	3	Doloremque ad hic culpa voluptatibus.	completed	2026-02-20 14:10:31	2026-02-20 14:10:31	2026-02-20 14:10:31
240	3	Et enim quia quasi maxime nisi.	failed	\N	2026-02-01 14:10:31	2026-02-01 14:10:31
241	3	Fugiat perspiciatis at non qui.	completed	2026-04-08 14:10:31	2026-04-08 14:10:31	2026-04-08 14:10:31
242	3	Sapiente iste aut minus.	completed	2026-04-06 14:10:31	2026-04-06 14:10:31	2026-04-06 14:10:31
243	3	Autem suscipit quia voluptas dolorum.	completed	2026-05-07 14:10:31	2026-05-07 14:10:31	2026-05-07 14:10:31
244	3	Sit et rerum illo.	completed	2026-04-18 14:10:31	2026-04-18 14:10:31	2026-04-18 14:10:31
245	3	Quia in dolores.	pending	\N	2026-01-28 14:10:31	2026-01-28 14:10:31
246	3	Necessitatibus reprehenderit voluptas est et.	completed	2026-04-22 14:10:31	2026-04-22 14:10:31	2026-04-22 14:10:31
247	3	Architecto vitae repudiandae quia velit blanditiis.	completed	2026-02-06 14:10:31	2026-02-06 14:10:31	2026-02-06 14:10:31
248	3	Aut quis rerum incidunt voluptates.	completed	2026-06-03 14:10:31	2026-06-03 14:10:31	2026-06-03 14:10:31
249	3	Alias similique excepturi eius animi quam.	completed	2026-04-08 14:10:31	2026-04-08 14:10:31	2026-04-08 14:10:31
250	3	Aliquid pariatur ad autem fugit.	pending	\N	2026-06-04 14:10:31	2026-06-04 14:10:31
251	3	Velit enim assumenda.	completed	2026-03-05 14:10:31	2026-03-05 14:10:31	2026-03-05 14:10:31
252	3	Ipsum et tempora eveniet saepe.	pending	\N	2026-06-06 14:10:31	2026-06-06 14:10:31
253	3	Nisi blanditiis vel qui.	failed	\N	2026-02-14 14:10:31	2026-02-14 14:10:31
254	3	Similique dicta hic pariatur corporis.	completed	2026-04-20 14:10:31	2026-04-20 14:10:31	2026-04-20 14:10:31
255	3	Et voluptatem ad nam adipisci.	completed	2026-05-07 14:10:31	2026-05-07 14:10:31	2026-05-07 14:10:31
256	3	Quidem illum quisquam delectus.	completed	2026-01-12 14:10:31	2026-01-12 14:10:31	2026-01-12 14:10:31
257	3	Non corrupti laborum.	completed	2026-02-17 14:10:31	2026-02-17 14:10:31	2026-02-17 14:10:31
258	3	Assumenda consequatur beatae facere quia consequuntur.	completed	2026-05-24 14:10:31	2026-05-24 14:10:31	2026-05-24 14:10:31
259	3	Nihil exercitationem voluptas voluptatem placeat.	completed	2025-12-16 14:10:31	2025-12-16 14:10:31	2025-12-16 14:10:31
260	3	Est culpa assumenda pariatur.	completed	2026-06-04 14:10:31	2026-06-04 14:10:31	2026-06-04 14:10:31
261	3	Non et ut maiores consequatur.	completed	2026-01-28 14:10:31	2026-01-28 14:10:31	2026-01-28 14:10:31
262	3	Praesentium qui eos et.	completed	2026-04-01 14:10:31	2026-04-01 14:10:31	2026-04-01 14:10:31
263	3	Voluptatem ab architecto.	pending	\N	2026-03-16 14:10:31	2026-03-16 14:10:31
264	3	Quos et dolor qui temporibus.	completed	2026-06-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
265	3	Voluptatem nihil consequatur quia.	completed	2026-04-05 14:10:31	2026-04-05 14:10:31	2026-04-05 14:10:31
266	3	Numquam sit iusto ipsam.	completed	2026-01-26 14:10:31	2026-01-26 14:10:31	2026-01-26 14:10:31
267	3	Pariatur consectetur omnis sunt id.	pending	\N	2026-04-28 14:10:31	2026-04-28 14:10:31
268	3	Odio corrupti sint suscipit odit.	completed	2026-05-07 14:10:31	2026-05-07 14:10:31	2026-05-07 14:10:31
269	3	Laborum possimus exercitationem porro.	completed	2026-01-30 14:10:31	2026-01-30 14:10:31	2026-01-30 14:10:31
270	3	Autem unde voluptate.	completed	2026-01-15 14:10:31	2026-01-15 14:10:31	2026-01-15 14:10:31
271	3	Quam nihil ipsam molestiae alias.	completed	2026-05-06 14:10:31	2026-05-06 14:10:31	2026-05-06 14:10:31
272	3	Praesentium vel unde placeat autem.	pending	\N	2026-03-09 14:10:31	2026-03-09 14:10:31
273	3	Sapiente dolor harum eligendi harum.	pending	\N	2026-06-09 14:10:31	2026-06-09 14:10:31
274	3	Minima ducimus adipisci illum sit necessitatibus.	completed	2026-03-24 14:10:31	2026-03-24 14:10:31	2026-03-24 14:10:31
275	3	Cum consectetur laboriosam perferendis.	completed	2026-05-29 14:10:31	2026-05-29 14:10:31	2026-05-29 14:10:31
276	3	Repellat cumque tenetur aut at.	completed	2026-04-09 14:10:31	2026-04-09 14:10:31	2026-04-09 14:10:31
277	3	Recusandae sit nihil et.	pending	\N	2026-04-22 14:10:31	2026-04-22 14:10:31
278	3	Enim architecto provident nesciunt saepe.	completed	2025-12-30 14:10:31	2025-12-30 14:10:31	2025-12-30 14:10:31
279	3	Esse qui amet minus.	pending	\N	2026-02-08 14:10:31	2026-02-08 14:10:31
280	3	Modi sunt qui.	completed	2026-05-20 14:10:31	2026-05-20 14:10:31	2026-05-20 14:10:31
281	3	Error aperiam omnis doloremque.	completed	2026-02-09 14:10:31	2026-02-09 14:10:31	2026-02-09 14:10:31
282	3	Eos hic reprehenderit corrupti illo quisquam.	completed	2026-03-19 14:10:31	2026-03-19 14:10:31	2026-03-19 14:10:31
283	3	Enim omnis excepturi odit atque earum.	failed	\N	2026-01-12 14:10:31	2026-01-12 14:10:31
284	3	Et ut repellat voluptate nam similique.	completed	2026-03-08 14:10:31	2026-03-08 14:10:31	2026-03-08 14:10:31
285	3	Unde est optio molestiae.	completed	2026-02-05 14:10:31	2026-02-05 14:10:31	2026-02-05 14:10:31
286	3	Illo laborum esse.	completed	2026-02-28 14:10:31	2026-02-28 14:10:31	2026-02-28 14:10:31
287	3	Fugit enim nemo ut est.	completed	2026-02-09 14:10:31	2026-02-09 14:10:31	2026-02-09 14:10:31
288	3	Tenetur possimus id aliquam.	completed	2026-04-24 14:10:31	2026-04-24 14:10:31	2026-04-24 14:10:31
289	3	Qui et voluptatum quia et.	completed	2025-12-27 14:10:31	2025-12-27 14:10:31	2025-12-27 14:10:31
290	3	Et unde voluptatem provident.	completed	2026-03-21 14:10:31	2026-03-21 14:10:31	2026-03-21 14:10:31
291	3	Ad blanditiis laudantium.	completed	2026-05-02 14:10:31	2026-05-02 14:10:31	2026-05-02 14:10:31
292	4	Omnis qui minus qui error.	completed	2026-01-04 14:10:31	2026-01-04 14:10:31	2026-01-04 14:10:31
293	4	Molestiae dicta libero dolorem ut asperiores.	completed	2026-02-10 14:10:31	2026-02-10 14:10:31	2026-02-10 14:10:31
294	4	Amet dolore est tempora dolores rerum.	completed	2026-01-16 14:10:31	2026-01-16 14:10:31	2026-01-16 14:10:31
295	4	Non est repellendus ipsam laborum.	completed	2026-01-27 14:10:31	2026-01-27 14:10:31	2026-01-27 14:10:31
296	4	Omnis soluta esse animi.	completed	2026-02-16 14:10:31	2026-02-16 14:10:31	2026-02-16 14:10:31
297	4	Rerum aliquid qui sint in.	pending	\N	2025-12-27 14:10:31	2025-12-27 14:10:31
298	4	Minima tenetur ducimus eius quo.	completed	2026-05-20 14:10:31	2026-05-20 14:10:31	2026-05-20 14:10:31
299	4	Alias omnis pariatur minima nesciunt.	completed	2025-12-17 14:10:31	2025-12-17 14:10:31	2025-12-17 14:10:31
300	4	Odit harum mollitia odio eveniet.	failed	\N	2026-02-05 14:10:31	2026-02-05 14:10:31
301	4	Non molestias maiores.	failed	\N	2026-06-03 14:10:31	2026-06-03 14:10:31
302	4	Praesentium assumenda et omnis nulla.	completed	2026-01-24 14:10:31	2026-01-24 14:10:31	2026-01-24 14:10:31
303	4	Tenetur voluptas occaecati.	completed	2026-02-06 14:10:31	2026-02-06 14:10:31	2026-02-06 14:10:31
304	4	Totam perspiciatis et dolorum.	completed	2026-01-24 14:10:31	2026-01-24 14:10:31	2026-01-24 14:10:31
305	4	Est unde voluptatum id.	completed	2026-04-21 14:10:31	2026-04-21 14:10:31	2026-04-21 14:10:31
306	4	Sed laboriosam odit et consequatur et.	completed	2026-03-06 14:10:31	2026-03-06 14:10:31	2026-03-06 14:10:31
307	4	Consequatur fugiat facilis.	completed	2026-02-12 14:10:31	2026-02-12 14:10:31	2026-02-12 14:10:31
308	4	Earum cupiditate fugiat.	completed	2026-02-16 14:10:31	2026-02-16 14:10:31	2026-02-16 14:10:31
309	4	Corrupti odio modi perferendis et.	completed	2026-05-08 14:10:31	2026-05-08 14:10:31	2026-05-08 14:10:31
310	4	Vitae sint nihil sequi sequi.	failed	\N	2026-04-26 14:10:31	2026-04-26 14:10:31
311	4	Ullam cupiditate et consequatur et laboriosam.	completed	2026-04-08 14:10:31	2026-04-08 14:10:31	2026-04-08 14:10:31
312	4	Magni autem architecto qui nulla.	completed	2026-02-07 14:10:31	2026-02-07 14:10:31	2026-02-07 14:10:31
313	4	Quidem et ullam quos expedita.	completed	2026-06-09 14:10:31	2026-06-09 14:10:31	2026-06-09 14:10:31
314	4	Quisquam voluptatem eos occaecati cumque.	completed	2026-04-23 14:10:31	2026-04-23 14:10:31	2026-04-23 14:10:31
315	4	Earum non quas perferendis est.	completed	2026-03-21 14:10:31	2026-03-21 14:10:31	2026-03-21 14:10:31
316	4	Nemo provident placeat ducimus et ducimus.	pending	\N	2026-05-08 14:10:31	2026-05-08 14:10:31
317	4	Aspernatur architecto aperiam dolores.	completed	2026-05-05 14:10:31	2026-05-05 14:10:31	2026-05-05 14:10:31
318	4	Enim beatae distinctio sequi.	completed	2026-05-04 14:10:31	2026-05-04 14:10:31	2026-05-04 14:10:31
319	4	Neque error et accusantium ut.	completed	2026-02-28 14:10:31	2026-02-28 14:10:31	2026-02-28 14:10:31
320	4	Cum quibusdam aliquam.	completed	2026-04-08 14:10:31	2026-04-08 14:10:31	2026-04-08 14:10:31
321	4	Sit deserunt itaque ut.	completed	2026-06-06 14:10:31	2026-06-06 14:10:31	2026-06-06 14:10:31
322	4	Vero veniam culpa.	failed	\N	2026-04-08 14:10:31	2026-04-08 14:10:31
323	4	Laboriosam molestias sapiente veniam.	pending	\N	2026-02-21 14:10:31	2026-02-21 14:10:31
324	4	Occaecati voluptatem labore totam qui.	completed	2025-12-14 14:10:31	2025-12-14 14:10:31	2025-12-14 14:10:31
325	4	Perferendis ex fuga nulla quia.	failed	\N	2026-04-04 14:10:31	2026-04-04 14:10:31
326	4	Id facilis perferendis laboriosam.	failed	\N	2026-01-30 14:10:31	2026-01-30 14:10:31
327	4	Temporibus repudiandae recusandae ad consequatur qui.	pending	\N	2026-02-28 14:10:31	2026-02-28 14:10:31
328	4	Consequatur voluptatem quia est.	completed	2025-12-25 14:10:31	2025-12-25 14:10:31	2025-12-25 14:10:31
329	4	Tempora ipsa perferendis ex ut.	pending	\N	2026-01-26 14:10:31	2026-01-26 14:10:31
330	4	Odio et deserunt vel quia.	completed	2026-03-13 14:10:31	2026-03-13 14:10:31	2026-03-13 14:10:31
331	4	Sunt sunt dolor a.	completed	2026-01-25 14:10:31	2026-01-25 14:10:31	2026-01-25 14:10:31
332	4	Corrupti itaque ea vitae itaque fugit.	completed	2026-02-20 14:10:31	2026-02-20 14:10:31	2026-02-20 14:10:31
333	4	Veritatis qui molestias ipsa natus velit.	completed	2026-04-05 14:10:31	2026-04-05 14:10:31	2026-04-05 14:10:31
334	4	Natus voluptatum odit suscipit sint.	completed	2026-01-30 14:10:31	2026-01-30 14:10:31	2026-01-30 14:10:31
335	4	Porro quisquam ipsam.	completed	2026-03-29 14:10:31	2026-03-29 14:10:31	2026-03-29 14:10:31
336	4	Est velit aut pariatur sapiente.	completed	2026-04-29 14:10:31	2026-04-29 14:10:31	2026-04-29 14:10:31
337	4	Commodi repudiandae impedit molestiae numquam hic.	completed	2026-05-05 14:10:31	2026-05-05 14:10:31	2026-05-05 14:10:31
338	4	Et et et.	completed	2026-03-24 14:10:31	2026-03-24 14:10:31	2026-03-24 14:10:31
339	4	Sint distinctio temporibus necessitatibus.	completed	2026-02-17 14:10:31	2026-02-17 14:10:31	2026-02-17 14:10:31
340	4	Provident ab similique.	completed	2026-02-14 14:10:31	2026-02-14 14:10:31	2026-02-14 14:10:31
341	4	Veritatis molestiae sint nostrum excepturi eius.	completed	2026-02-14 14:10:31	2026-02-14 14:10:31	2026-02-14 14:10:31
342	5	Ea quos sit ut.	completed	2026-01-14 14:10:31	2026-01-14 14:10:31	2026-01-14 14:10:31
343	5	Enim quae facere fugit.	completed	2025-12-17 14:10:31	2025-12-17 14:10:31	2025-12-17 14:10:31
344	5	Quidem incidunt molestias nesciunt dolor.	completed	2026-01-21 14:10:31	2026-01-21 14:10:31	2026-01-21 14:10:31
345	5	Quasi consequatur totam tempore suscipit.	completed	2026-03-14 14:10:31	2026-03-14 14:10:31	2026-03-14 14:10:31
346	5	Error ad ut dolores nobis voluptas.	completed	2026-03-25 14:10:31	2026-03-25 14:10:31	2026-03-25 14:10:31
347	5	Eius eum officiis enim similique.	completed	2026-04-23 14:10:31	2026-04-23 14:10:31	2026-04-23 14:10:31
348	5	Tenetur quae eveniet laboriosam quos rerum.	completed	2026-04-01 14:10:31	2026-04-01 14:10:31	2026-04-01 14:10:31
349	5	Placeat vel quis.	completed	2026-04-11 14:10:31	2026-04-11 14:10:31	2026-04-11 14:10:31
350	5	Eum commodi voluptatem sit natus.	completed	2026-05-13 14:10:31	2026-05-13 14:10:31	2026-05-13 14:10:31
351	5	Magni et aperiam omnis aliquid aut.	pending	\N	2026-01-26 14:10:31	2026-01-26 14:10:31
352	5	Aspernatur sed quia fugit veritatis.	pending	\N	2026-03-17 14:10:31	2026-03-17 14:10:31
353	5	Quis voluptas atque nemo itaque.	completed	2026-05-04 14:10:31	2026-05-04 14:10:31	2026-05-04 14:10:31
354	5	Quod eum dolor dolore deleniti.	completed	2026-05-22 14:10:31	2026-05-22 14:10:31	2026-05-22 14:10:31
355	5	Placeat necessitatibus est atque ut.	completed	2026-04-23 14:10:31	2026-04-23 14:10:31	2026-04-23 14:10:31
356	5	Quam sint id.	completed	2026-01-24 14:10:31	2026-01-24 14:10:31	2026-01-24 14:10:31
357	5	Eveniet possimus commodi fugit sunt.	pending	\N	2026-03-18 14:10:31	2026-03-18 14:10:31
358	5	Optio nemo enim est.	completed	2026-05-10 14:10:31	2026-05-10 14:10:31	2026-05-10 14:10:31
359	5	Et pariatur totam voluptate blanditiis quos.	pending	\N	2026-02-05 14:10:31	2026-02-05 14:10:31
360	5	Veritatis ducimus dolores.	completed	2026-04-10 14:10:31	2026-04-10 14:10:31	2026-04-10 14:10:31
361	5	Porro animi ut ex quia aut.	completed	2026-03-13 14:10:31	2026-03-13 14:10:31	2026-03-13 14:10:31
362	5	Nihil aliquam debitis magnam esse.	completed	2025-12-29 14:10:31	2025-12-29 14:10:31	2025-12-29 14:10:31
363	5	Officiis aperiam expedita ut eum.	completed	2026-01-03 14:10:31	2026-01-03 14:10:31	2026-01-03 14:10:31
364	5	Magni quam non sint sint quidem.	completed	2026-02-17 14:10:31	2026-02-17 14:10:31	2026-02-17 14:10:31
365	5	Magni id incidunt.	failed	\N	2026-05-25 14:10:31	2026-05-25 14:10:31
366	5	Fuga nulla sit eveniet eligendi.	failed	\N	2026-06-01 14:10:31	2026-06-01 14:10:31
367	5	Est doloremque sapiente libero praesentium qui.	completed	2026-01-30 14:10:31	2026-01-30 14:10:31	2026-01-30 14:10:31
368	5	Adipisci aliquam quo accusantium neque.	failed	\N	2026-04-08 14:10:31	2026-04-08 14:10:31
369	5	Ut sint qui maxime.	completed	2026-04-03 14:10:31	2026-04-03 14:10:31	2026-04-03 14:10:31
370	5	Voluptatem et dolores sed dolore.	completed	2026-03-16 14:10:31	2026-03-16 14:10:31	2026-03-16 14:10:31
371	5	Nulla quo ut.	completed	2026-05-15 14:10:31	2026-05-15 14:10:31	2026-05-15 14:10:31
372	5	Temporibus aperiam libero ducimus ea.	pending	\N	2026-03-15 14:10:31	2026-03-15 14:10:31
373	5	Et voluptatem voluptate.	completed	2026-04-21 14:10:31	2026-04-21 14:10:31	2026-04-21 14:10:31
374	5	Accusantium laudantium consectetur ratione.	pending	\N	2026-05-22 14:10:31	2026-05-22 14:10:31
375	5	Ea et aperiam.	completed	2026-05-14 14:10:31	2026-05-14 14:10:31	2026-05-14 14:10:31
376	5	Porro aliquam ad.	completed	2026-05-28 14:10:31	2026-05-28 14:10:31	2026-05-28 14:10:31
377	5	Debitis magni delectus quo.	completed	2026-06-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
378	5	Et earum similique autem impedit vero.	completed	2025-12-19 14:10:31	2025-12-19 14:10:31	2025-12-19 14:10:31
379	5	Numquam autem qui quam.	completed	2026-05-26 14:10:31	2026-05-26 14:10:31	2026-05-26 14:10:31
380	5	Impedit neque distinctio.	completed	2026-04-15 14:10:31	2026-04-15 14:10:31	2026-04-15 14:10:31
381	5	Non aut voluptas.	completed	2026-04-08 14:10:31	2026-04-08 14:10:31	2026-04-08 14:10:31
382	5	Aut qui sunt eum.	completed	2026-01-07 14:10:31	2026-01-07 14:10:31	2026-01-07 14:10:31
383	5	Ducimus temporibus est excepturi recusandae.	completed	2026-03-29 14:10:31	2026-03-29 14:10:31	2026-03-29 14:10:31
384	5	Amet aspernatur qui cumque ut.	completed	2025-12-14 14:10:31	2025-12-14 14:10:31	2025-12-14 14:10:31
385	5	Sint amet facere esse nobis quod.	completed	2026-01-25 14:10:31	2026-01-25 14:10:31	2026-01-25 14:10:31
386	5	Dolor quam animi unde.	completed	2026-03-29 14:10:31	2026-03-29 14:10:31	2026-03-29 14:10:31
387	5	Qui ullam dignissimos.	failed	\N	2026-04-24 14:10:31	2026-04-24 14:10:31
388	5	Error qui quibusdam quisquam.	pending	\N	2026-03-13 14:10:31	2026-03-13 14:10:31
389	5	Modi dolorem itaque beatae.	completed	2026-01-24 14:10:31	2026-01-24 14:10:31	2026-01-24 14:10:31
390	5	Odit voluptate eos eos.	completed	2026-04-21 14:10:31	2026-04-21 14:10:31	2026-04-21 14:10:31
391	5	Qui fuga et sunt ad.	completed	2026-02-10 14:10:31	2026-02-10 14:10:31	2026-02-10 14:10:31
392	5	In tempora laudantium facilis commodi porro.	completed	2026-06-03 14:10:31	2026-06-03 14:10:31	2026-06-03 14:10:31
393	5	Aut ullam ipsa et.	completed	2025-12-16 14:10:31	2025-12-16 14:10:31	2025-12-16 14:10:31
394	5	Incidunt ducimus quisquam aliquam.	completed	2026-04-29 14:10:31	2026-04-29 14:10:31	2026-04-29 14:10:31
395	5	Incidunt rerum impedit earum perspiciatis quibusdam.	completed	2026-03-21 14:10:31	2026-03-21 14:10:31	2026-03-21 14:10:31
396	5	Labore voluptas et tempora ab.	pending	\N	2026-05-04 14:10:31	2026-05-04 14:10:31
397	5	Dolor tempore quo in corporis.	completed	2026-02-23 14:10:31	2026-02-23 14:10:31	2026-02-23 14:10:31
398	5	Quibusdam vero quia cupiditate at.	completed	2026-02-25 14:10:31	2026-02-25 14:10:31	2026-02-25 14:10:31
399	5	Quam numquam iste.	completed	2026-03-06 14:10:31	2026-03-06 14:10:31	2026-03-06 14:10:31
400	5	Error pariatur necessitatibus consectetur.	completed	2026-03-16 14:10:31	2026-03-16 14:10:31	2026-03-16 14:10:31
401	5	Sunt saepe neque ea facere qui.	completed	2026-04-16 14:10:31	2026-04-16 14:10:31	2026-04-16 14:10:31
402	5	Inventore ullam optio nemo illum.	failed	\N	2026-04-17 14:10:31	2026-04-17 14:10:31
403	5	Vero quaerat rem non ea.	completed	2026-06-01 14:10:31	2026-06-01 14:10:31	2026-06-01 14:10:31
404	5	Placeat modi cum.	completed	2026-03-29 14:10:31	2026-03-29 14:10:31	2026-03-29 14:10:31
405	5	Consequatur excepturi architecto.	completed	2026-01-17 14:10:31	2026-01-17 14:10:31	2026-01-17 14:10:31
406	5	Qui odio numquam perferendis velit.	completed	2026-04-27 14:10:31	2026-04-27 14:10:31	2026-04-27 14:10:31
407	5	Unde ex fuga nihil aliquam.	completed	2025-12-16 14:10:31	2025-12-16 14:10:31	2025-12-16 14:10:31
408	5	Et occaecati et et autem.	completed	2025-12-18 14:10:31	2025-12-18 14:10:31	2025-12-18 14:10:31
409	5	Non alias voluptatem quasi mollitia.	pending	\N	2026-01-22 14:10:31	2026-01-22 14:10:31
410	6	Similique sit cupiditate.	completed	2026-04-03 14:10:31	2026-04-03 14:10:31	2026-04-03 14:10:31
411	6	Perspiciatis et porro enim impedit.	completed	2025-12-18 14:10:31	2025-12-18 14:10:31	2025-12-18 14:10:31
412	6	Deleniti voluptatum vero.	completed	2026-04-12 14:10:31	2026-04-12 14:10:31	2026-04-12 14:10:31
413	6	Vel cupiditate sit beatae unde.	completed	2026-04-18 14:10:31	2026-04-18 14:10:31	2026-04-18 14:10:31
414	6	Commodi qui officia aspernatur rerum.	completed	2026-04-22 14:10:31	2026-04-22 14:10:31	2026-04-22 14:10:31
415	6	Corporis quibusdam sit magnam vel.	completed	2026-06-08 14:10:31	2026-06-08 14:10:31	2026-06-08 14:10:31
416	6	Tempore tenetur sunt et.	completed	2026-03-07 14:10:31	2026-03-07 14:10:31	2026-03-07 14:10:31
417	6	Aut qui et ex.	completed	2025-12-15 14:10:31	2025-12-15 14:10:31	2025-12-15 14:10:31
418	6	Eligendi tenetur tempora necessitatibus corrupti.	completed	2026-04-09 14:10:31	2026-04-09 14:10:31	2026-04-09 14:10:31
419	6	Repellat similique et.	completed	2025-12-27 14:10:31	2025-12-27 14:10:31	2025-12-27 14:10:31
420	6	Aut perspiciatis rem eum nihil.	completed	2026-04-02 14:10:31	2026-04-02 14:10:31	2026-04-02 14:10:31
421	6	Qui esse voluptatem qui.	completed	2025-12-22 14:10:31	2025-12-22 14:10:31	2025-12-22 14:10:31
422	6	Aliquam laboriosam ut.	completed	2026-02-09 14:10:31	2026-02-09 14:10:31	2026-02-09 14:10:31
423	6	Nihil iste maiores consequatur.	completed	2026-04-18 14:10:31	2026-04-18 14:10:31	2026-04-18 14:10:31
424	6	Rerum eligendi quos tenetur sunt.	completed	2026-06-03 14:10:31	2026-06-03 14:10:31	2026-06-03 14:10:31
425	6	Exercitationem ut pariatur doloribus.	completed	2026-01-24 14:10:31	2026-01-24 14:10:31	2026-01-24 14:10:31
426	6	Asperiores libero accusantium molestiae soluta sequi.	completed	2026-04-25 14:10:31	2026-04-25 14:10:31	2026-04-25 14:10:31
427	6	Id suscipit et unde.	completed	2026-02-22 14:10:31	2026-02-22 14:10:31	2026-02-22 14:10:31
428	6	Perspiciatis omnis quia sit esse.	completed	2026-04-04 14:10:31	2026-04-04 14:10:31	2026-04-04 14:10:31
429	6	Aut illo cum.	completed	2026-04-12 14:10:31	2026-04-12 14:10:31	2026-04-12 14:10:31
430	6	Aperiam omnis praesentium sed.	failed	\N	2025-12-20 14:10:31	2025-12-20 14:10:31
431	6	Voluptatibus beatae enim repudiandae nihil.	failed	\N	2026-02-27 14:10:31	2026-02-27 14:10:31
432	6	Eius officiis nostrum earum.	pending	\N	2026-02-15 14:10:31	2026-02-15 14:10:31
433	6	Expedita dolores corporis placeat et.	completed	2026-03-19 14:10:31	2026-03-19 14:10:31	2026-03-19 14:10:31
434	6	Iusto ipsam et impedit.	completed	2026-06-04 14:10:31	2026-06-04 14:10:31	2026-06-04 14:10:31
435	6	Placeat ipsum quidem architecto ut.	completed	2026-06-03 14:10:31	2026-06-03 14:10:31	2026-06-03 14:10:31
436	6	Dolorem voluptatibus commodi nulla.	completed	2026-05-11 14:10:31	2026-05-11 14:10:31	2026-05-11 14:10:31
437	6	Pariatur dolorem distinctio culpa aperiam.	completed	2026-01-10 14:10:31	2026-01-10 14:10:31	2026-01-10 14:10:31
438	6	Labore qui qui et molestiae dolores.	pending	\N	2026-04-29 14:10:31	2026-04-29 14:10:31
439	6	Aut vitae dignissimos sed.	completed	2026-03-18 14:10:31	2026-03-18 14:10:31	2026-03-18 14:10:31
440	6	Rerum laborum harum sit quisquam minima.	failed	\N	2026-03-24 14:10:31	2026-03-24 14:10:31
441	6	Nemo et voluptatem enim.	completed	2026-06-05 14:10:31	2026-06-05 14:10:31	2026-06-05 14:10:31
442	6	Ut voluptates odit quos necessitatibus harum.	completed	2026-01-17 14:10:31	2026-01-17 14:10:31	2026-01-17 14:10:31
443	6	Architecto minima itaque.	completed	2026-01-09 14:10:31	2026-01-09 14:10:31	2026-01-09 14:10:31
444	6	Minus et consequuntur laboriosam esse.	completed	2025-12-30 14:10:31	2025-12-30 14:10:31	2025-12-30 14:10:31
445	6	Eius modi eum voluptatem facilis.	completed	2026-05-05 14:10:31	2026-05-05 14:10:31	2026-05-05 14:10:31
446	6	Asperiores ut sunt.	completed	2026-04-20 14:10:31	2026-04-20 14:10:31	2026-04-20 14:10:31
447	6	Et voluptate dolorem repellat.	completed	2026-01-22 14:10:31	2026-01-22 14:10:31	2026-01-22 14:10:31
448	6	Deserunt quidem pariatur dignissimos sunt molestiae.	pending	\N	2025-12-30 14:10:31	2025-12-30 14:10:31
449	6	Rerum neque error fuga id et.	completed	2026-06-10 14:10:31	2026-06-10 14:10:31	2026-06-10 14:10:31
450	6	Aut nihil repellat.	completed	2025-12-24 14:10:31	2025-12-24 14:10:31	2025-12-24 14:10:31
451	6	Odio nisi illo doloremque facilis.	completed	2026-03-03 14:10:31	2026-03-03 14:10:31	2026-03-03 14:10:31
452	6	Libero iusto necessitatibus in.	completed	2026-02-28 14:10:31	2026-02-28 14:10:31	2026-02-28 14:10:31
453	6	Ut soluta laboriosam est.	completed	2025-12-19 14:10:31	2025-12-19 14:10:31	2025-12-19 14:10:31
454	6	Commodi et exercitationem ducimus sed aliquam.	completed	2026-01-26 14:10:31	2026-01-26 14:10:31	2026-01-26 14:10:31
455	6	Nam qui possimus.	completed	2026-01-27 14:10:31	2026-01-27 14:10:31	2026-01-27 14:10:31
456	6	Eaque dolorum veniam sequi.	completed	2026-04-15 14:10:31	2026-04-15 14:10:31	2026-04-15 14:10:31
457	6	Quos qui animi voluptatem illum.	completed	2026-04-01 14:10:31	2026-04-01 14:10:31	2026-04-01 14:10:31
\.


--
-- Data for Name: agents; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.agents (id, team_id, name, status, created_at, updated_at, role) FROM stdin;
1	1	AI Agent 1	offline	2026-06-11 14:10:29	2026-06-11 14:10:29	Code Review Bot
2	1	AI Agent 2	offline	2026-06-11 14:10:29	2026-06-11 14:10:29	Content Curator
3	2	AI Agent 3	online	2026-06-11 14:10:29	2026-06-11 14:10:29	Compliance Auditor
4	2	AI Agent 4	offline	2026-06-11 14:10:29	2026-06-11 14:10:29	Onboarding Assistant
5	3	AI Agent 5	idle	2026-06-11 14:10:29	2026-06-11 14:10:29	Analytics Agent
6	3	AI Agent 6	offline	2026-06-11 14:10:29	2026-06-11 14:10:29	Code Review Bot
\.


--
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.cache (key, value, expiration) FROM stdin;
laravel-cache-5c785c036466adea360111aa28563bfd556b5fba:timer	i:1781187880;	1781187880
laravel-cache-5c785c036466adea360111aa28563bfd556b5fba	i:1;	1781187880
\.


--
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.cache_locks (key, owner, expiration) FROM stdin;
\.


--
-- Data for Name: courses; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.courses (id, title, total_lessons, created_at, updated_at) FROM stdin;
1	Aliquam commodi sit.	13	2026-06-11 14:10:29	2026-06-11 14:10:29
2	Et dignissimos provident ipsa.	11	2026-06-11 14:10:29	2026-06-11 14:10:29
3	Quis nisi et.	24	2026-06-11 14:10:29	2026-06-11 14:10:29
4	Consequatur aliquid natus.	24	2026-06-11 14:10:29	2026-06-11 14:10:29
5	Ab dolores quidem sunt.	16	2026-06-11 14:10:29	2026-06-11 14:10:29
6	Non sunt.	5	2026-06-11 14:10:29	2026-06-11 14:10:29
7	Accusantium repellendus dolore corporis.	21	2026-06-11 14:10:29	2026-06-11 14:10:29
8	Nemo iste ad.	8	2026-06-11 14:10:29	2026-06-11 14:10:29
9	Illum harum aliquam est.	14	2026-06-11 14:10:29	2026-06-11 14:10:29
10	Nobis soluta enim accusantium.	15	2026-06-11 14:10:29	2026-06-11 14:10:29
11	Aut earum omnis.	13	2026-06-11 14:10:29	2026-06-11 14:10:29
12	Hic ipsum quidem aperiam.	19	2026-06-11 14:10:29	2026-06-11 14:10:29
13	Voluptas incidunt culpa.	19	2026-06-11 14:10:29	2026-06-11 14:10:29
14	Eveniet a nam eligendi.	25	2026-06-11 14:10:29	2026-06-11 14:10:29
15	Ea aspernatur consectetur molestiae.	8	2026-06-11 14:10:29	2026-06-11 14:10:29
16	Possimus sit aspernatur.	5	2026-06-11 14:10:29	2026-06-11 14:10:29
17	Soluta voluptas non.	20	2026-06-11 14:10:29	2026-06-11 14:10:29
18	Maxime ex qui.	21	2026-06-11 14:10:29	2026-06-11 14:10:29
19	Molestiae voluptatem.	10	2026-06-11 14:10:29	2026-06-11 14:10:29
20	Porro doloremque eum.	15	2026-06-11 14:10:29	2026-06-11 14:10:29
21	Voluptate dignissimos quia alias.	22	2026-06-11 14:10:29	2026-06-11 14:10:29
22	Incidunt nobis.	15	2026-06-11 14:10:29	2026-06-11 14:10:29
23	Officiis assumenda vel.	18	2026-06-11 14:10:29	2026-06-11 14:10:29
24	Modi numquam.	13	2026-06-11 14:10:29	2026-06-11 14:10:29
25	Aut eveniet id non.	9	2026-06-11 14:10:29	2026-06-11 14:10:29
\.


--
-- Data for Name: enrollments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.enrollments (id, user_id, course_id, completed_lessons, completion_pct, completed_at, due_date, created_at, updated_at, hours_spent) FROM stdin;
1	1	5	13	80.00	\N	2026-05-20	2026-05-02 14:10:29	2026-05-02 14:10:29	7.04
2	1	6	3	60.00	\N	2026-05-10	2026-02-03 14:10:29	2026-02-03 14:10:29	3.20
3	1	11	2	17.00	\N	2026-08-12	2026-04-08 14:10:29	2026-04-08 14:10:29	7.67
4	1	12	11	59.00	\N	2026-08-14	2026-02-14 14:10:29	2026-02-14 14:10:29	10.64
5	1	18	10	49.00	\N	2026-08-06	2026-04-11 14:10:29	2026-04-11 14:10:29	14.28
6	1	19	0	0.00	\N	2026-09-01	2026-03-06 14:10:29	2026-03-06 14:10:29	8.90
7	3	2	3	29.00	\N	2026-07-30	2026-03-15 14:10:29	2026-03-15 14:10:29	5.28
8	3	11	1	7.00	\N	2026-05-18	2026-01-18 14:10:29	2026-01-18 14:10:29	8.71
9	3	15	4	54.00	\N	2026-05-28	2026-02-12 14:10:29	2026-02-12 14:10:29	4.48
10	3	25	8	91.00	\N	2026-05-13	2026-03-06 14:10:29	2026-03-06 14:10:29	3.78
11	4	2	3	29.00	\N	2026-06-20	2026-01-24 14:10:29	2026-01-24 14:10:29	8.80
12	4	3	18	73.00	\N	2026-08-24	2026-06-04 14:10:29	2026-06-04 14:10:29	20.88
13	4	6	3	63.00	\N	2026-04-13	2026-05-16 14:10:29	2026-05-16 14:10:29	2.10
14	4	7	6	27.00	\N	2026-08-03	2026-05-13 14:10:29	2026-05-13 14:10:29	18.06
15	4	18	11	54.00	\N	2026-06-18	2026-01-03 14:10:29	2026-01-03 14:10:29	18.27
16	4	20	7	44.00	\N	2026-08-28	2026-06-11 14:10:29	2026-06-11 14:10:29	9.90
17	5	3	22	93.00	\N	2026-06-03	2026-03-08 14:10:29	2026-03-08 14:10:29	13.92
18	5	14	10	41.00	\N	2026-06-18	2026-06-09 14:10:29	2026-06-09 14:10:29	20.00
19	5	15	3	40.00	\N	2026-06-27	2026-03-13 14:10:29	2026-03-13 14:10:29	5.36
20	5	21	3	14.00	\N	2026-08-08	2025-12-30 14:10:29	2025-12-30 14:10:29	11.22
21	6	3	14	58.00	\N	2026-06-27	2026-01-24 14:10:29	2026-01-24 14:10:29	12.96
22	6	8	7	82.00	\N	2026-05-09	2026-04-12 14:10:29	2026-04-12 14:10:29	5.44
23	6	9	3	18.00	\N	2026-06-15	2026-01-16 14:10:29	2026-01-16 14:10:29	5.74
24	6	17	0	1.00	\N	2026-08-01	2026-02-22 14:10:29	2026-02-22 14:10:29	12.80
25	6	18	1	6.00	\N	2026-09-08	2025-12-18 14:10:29	2025-12-18 14:10:29	15.96
26	6	19	7	68.00	\N	2026-08-05	2025-12-21 14:10:29	2025-12-21 14:10:29	6.70
27	6	25	0	1.00	\N	2026-06-14	2026-04-18 14:10:29	2026-04-18 14:10:29	4.41
28	7	5	8	53.00	\N	2026-07-14	2026-03-19 14:10:29	2026-03-19 14:10:29	12.96
29	7	9	3	19.00	\N	2026-05-23	2026-05-11 14:10:29	2026-05-11 14:10:29	9.24
30	7	14	7	29.00	\N	2026-05-08	2026-02-09 14:10:29	2026-02-09 14:10:29	14.00
31	7	15	2	30.00	\N	2026-08-20	2026-02-08 14:10:29	2026-02-08 14:10:29	4.96
32	7	17	8	39.00	\N	2026-06-26	2025-12-31 14:10:29	2025-12-31 14:10:29	13.60
33	7	24	12	89.00	\N	2026-08-13	2026-05-15 14:10:29	2026-05-15 14:10:29	10.14
34	8	1	6	46.00	\N	2026-07-26	2026-02-19 14:10:29	2026-02-19 14:10:29	10.66
35	8	8	6	75.00	\N	2026-06-12	2026-01-01 14:10:29	2026-01-01 14:10:29	4.24
36	8	14	6	25.00	\N	2026-06-27	2026-04-16 14:10:29	2026-04-16 14:10:29	11.50
37	8	15	5	67.00	\N	2026-04-15	2026-04-06 14:10:29	2026-04-06 14:10:29	6.64
38	8	18	14	68.00	\N	2026-08-01	2026-04-06 14:10:29	2026-04-06 14:10:29	9.45
39	8	23	9	51.00	\N	2026-08-11	2026-05-10 14:10:29	2026-05-10 14:10:29	8.28
40	8	25	9	95.00	\N	2026-05-18	2026-02-11 14:10:29	2026-02-11 14:10:29	8.10
41	10	1	3	26.00	\N	2026-06-17	2026-05-28 14:10:29	2026-05-28 14:10:29	6.89
42	10	2	10	90.00	\N	2026-08-09	2026-03-15 14:10:29	2026-03-15 14:10:29	7.59
43	10	6	1	11.00	\N	2026-05-30	2025-12-30 14:10:29	2025-12-30 14:10:29	4.15
44	10	7	4	21.00	\N	2026-09-08	2026-06-04 14:10:29	2026-06-04 14:10:29	12.60
45	10	8	7	89.00	\N	2026-06-15	2026-01-14 14:10:29	2026-01-14 14:10:29	6.64
46	10	9	13	91.00	\N	2026-07-18	2026-01-25 14:10:29	2026-01-25 14:10:29	8.54
47	11	5	8	47.00	\N	2026-06-29	2026-02-21 14:10:29	2026-02-21 14:10:29	8.80
48	11	20	5	30.00	\N	2026-08-22	2025-12-23 14:10:29	2025-12-23 14:10:29	7.50
49	11	23	11	62.00	\N	2026-08-05	2026-05-13 14:10:29	2026-05-13 14:10:29	11.88
50	12	3	4	17.00	\N	2026-09-06	2026-05-08 14:10:29	2026-05-08 14:10:29	17.28
51	12	7	1	7.00	\N	2026-08-16	2026-03-24 14:10:29	2026-03-24 14:10:29	10.08
52	12	12	0	2.00	\N	2026-08-20	2025-12-14 14:10:29	2025-12-14 14:10:29	13.49
53	12	17	2	9.00	\N	2026-07-10	2026-02-05 14:10:29	2026-02-05 14:10:29	12.60
54	13	2	9	80.00	\N	2026-06-19	2026-06-09 14:10:29	2026-06-09 14:10:29	4.62
55	13	10	12	79.00	\N	2026-05-16	2026-02-23 14:10:29	2026-02-23 14:10:29	12.45
56	13	12	3	17.00	\N	2026-07-25	2026-04-11 14:10:29	2026-04-11 14:10:29	8.55
57	13	13	9	45.00	\N	2026-07-29	2026-04-07 14:10:29	2026-04-07 14:10:29	11.97
58	13	14	15	58.00	\N	2026-06-21	2025-12-22 14:10:29	2025-12-22 14:10:29	16.50
59	13	19	7	69.00	\N	2026-04-16	2026-01-08 14:10:29	2026-01-08 14:10:29	5.50
60	13	23	17	96.00	\N	2026-08-22	2026-05-12 14:10:29	2026-05-12 14:10:29	8.28
61	14	2	9	82.00	\N	2026-08-15	2026-03-23 14:10:29	2026-03-23 14:10:29	7.92
62	14	7	18	87.00	\N	2026-08-13	2026-02-02 14:10:29	2026-02-02 14:10:29	9.03
63	14	8	8	95.00	\N	2026-08-06	2026-03-14 14:10:29	2026-03-14 14:10:29	6.72
64	14	25	7	78.00	\N	2026-06-23	2026-04-27 14:10:29	2026-04-27 14:10:29	6.03
65	15	5	8	50.00	\N	2026-04-26	2026-01-11 14:10:29	2026-01-11 14:10:29	13.76
66	15	12	5	26.00	\N	2026-05-05	2026-05-26 14:10:29	2026-05-26 14:10:29	8.36
67	15	13	11	58.00	\N	2026-07-07	2026-04-28 14:10:29	2026-04-28 14:10:29	7.60
68	15	19	6	64.00	\N	2026-08-01	2026-05-06 14:10:29	2026-05-06 14:10:29	6.00
69	15	20	7	44.00	\N	2026-04-16	2026-02-06 14:10:29	2026-02-06 14:10:29	13.05
70	15	23	8	43.00	\N	2026-08-05	2026-05-01 14:10:29	2026-05-01 14:10:29	13.86
71	15	24	6	45.00	\N	2026-06-26	2026-03-05 14:10:29	2026-03-05 14:10:29	5.33
72	16	3	13	56.00	\N	2026-07-14	2026-03-15 14:10:29	2026-03-15 14:10:29	16.08
73	16	12	14	72.00	\N	2026-08-22	2026-02-06 14:10:29	2026-02-06 14:10:29	12.16
74	16	16	1	18.00	\N	2026-06-01	2026-01-26 14:10:29	2026-01-26 14:10:29	3.25
75	16	19	3	31.00	\N	2026-08-27	2026-01-20 14:10:29	2026-01-20 14:10:29	5.60
76	16	24	5	42.00	\N	2026-07-25	2026-05-03 14:10:29	2026-05-03 14:10:29	6.50
77	16	25	6	64.00	\N	2026-05-22	2025-12-30 14:10:29	2025-12-30 14:10:29	6.03
78	17	1	0	3.00	\N	2026-08-27	2026-03-24 14:10:29	2026-03-24 14:10:29	6.63
79	17	3	3	13.00	\N	2026-06-28	2026-02-23 14:10:29	2026-02-23 14:10:29	14.40
80	17	17	5	23.00	\N	2026-08-05	2026-05-26 14:10:29	2026-05-26 14:10:29	14.20
81	18	1	7	54.00	\N	2026-07-14	2026-02-04 14:10:29	2026-02-04 14:10:29	10.40
82	18	6	2	49.00	\N	2026-09-02	2026-06-11 14:10:29	2026-06-11 14:10:29	4.30
83	18	10	8	53.00	\N	2026-05-28	2026-03-25 14:10:29	2026-03-25 14:10:29	9.00
84	18	21	10	45.00	\N	2026-05-27	2025-12-25 14:10:29	2025-12-25 14:10:29	10.12
85	18	22	4	26.00	\N	2026-08-29	2026-03-24 14:10:29	2026-03-24 14:10:29	7.65
86	18	23	1	4.00	\N	2026-06-01	2026-03-28 14:10:29	2026-03-28 14:10:29	14.94
87	19	1	0	1.00	\N	2026-04-24	2025-12-21 14:10:29	2025-12-21 14:10:29	9.36
88	19	6	0	2.00	\N	2026-05-03	2026-03-28 14:10:29	2026-03-28 14:10:29	3.40
89	19	8	6	75.00	\N	2026-04-26	2026-04-06 14:10:29	2026-04-06 14:10:29	6.08
90	19	11	0	0.00	\N	2026-05-01	2026-03-01 14:10:29	2026-03-01 14:10:29	9.75
91	19	16	5	91.00	\N	2026-04-21	2026-01-28 14:10:29	2026-01-28 14:10:29	2.95
92	19	21	20	90.00	\N	2026-08-02	2026-01-08 14:10:29	2026-01-08 14:10:29	19.36
93	19	24	1	7.00	\N	2026-05-28	2026-05-30 14:10:29	2026-05-30 14:10:29	9.36
94	21	1	12	89.00	\N	2026-06-22	2026-02-20 14:10:29	2026-02-20 14:10:29	8.32
95	21	2	2	22.00	\N	2026-06-03	2026-04-16 14:10:29	2026-04-16 14:10:29	5.83
96	21	15	8	98.00	\N	2026-08-25	2026-05-20 14:10:29	2026-05-20 14:10:29	5.20
97	21	18	1	4.00	\N	2026-08-11	2025-12-16 14:10:29	2025-12-16 14:10:29	15.33
98	21	20	2	13.00	\N	2026-05-19	2026-03-09 14:10:29	2026-03-09 14:10:29	10.35
99	21	22	13	85.00	\N	2026-08-22	2026-04-02 14:10:29	2026-04-02 14:10:29	6.00
100	22	1	5	40.00	\N	2026-07-22	2026-04-04 14:10:29	2026-04-04 14:10:29	9.49
101	22	4	4	17.00	\N	2026-08-21	2026-02-19 14:10:29	2026-02-19 14:10:29	18.72
102	22	9	8	54.00	\N	2026-06-22	2026-02-16 14:10:29	2026-02-16 14:10:29	7.70
103	22	10	6	38.00	\N	2026-08-23	2026-03-01 14:10:29	2026-03-01 14:10:29	12.45
104	22	13	12	65.00	\N	2026-07-13	2026-05-22 14:10:29	2026-05-22 14:10:29	15.77
105	22	14	22	87.00	\N	2026-05-10	2026-06-11 14:10:29	2026-06-11 14:10:29	10.25
106	22	19	3	33.00	\N	2026-07-12	2026-02-24 14:10:29	2026-02-24 14:10:29	8.60
107	23	3	1	4.00	\N	2026-07-20	2026-02-14 14:10:29	2026-02-14 14:10:29	14.16
108	23	6	3	59.00	\N	2026-04-27	2025-12-28 14:10:29	2025-12-28 14:10:29	3.70
109	23	11	2	15.00	\N	2026-08-28	2026-03-03 14:10:29	2026-03-03 14:10:29	9.75
110	23	13	2	8.00	\N	2026-07-21	2026-06-09 14:10:29	2026-06-09 14:10:29	12.16
111	23	15	3	35.00	\N	2026-08-01	2026-06-08 14:10:29	2026-06-08 14:10:29	4.00
112	23	17	2	8.00	\N	2026-08-13	2026-06-05 14:10:29	2026-06-05 14:10:29	15.40
113	24	1	4	32.00	\N	2026-08-14	2026-05-07 14:10:29	2026-05-07 14:10:29	6.63
114	24	11	0	1.00	\N	2026-09-05	2026-03-08 14:10:29	2026-03-08 14:10:29	8.06
115	24	25	5	53.00	\N	2026-09-01	2026-04-03 14:10:29	2026-04-03 14:10:29	4.86
116	25	1	11	85.00	\N	2026-07-01	2026-03-21 14:10:29	2026-03-21 14:10:29	5.46
117	25	2	3	29.00	\N	2026-08-01	2026-05-19 14:10:29	2026-05-19 14:10:29	5.39
118	25	5	9	54.00	\N	2026-08-26	2026-03-18 14:10:29	2026-03-18 14:10:29	13.76
119	25	6	5	99.00	\N	2026-07-24	2026-05-13 14:10:29	2026-05-13 14:10:29	3.80
120	25	11	0	1.00	\N	2026-06-08	2026-05-13 14:10:29	2026-05-13 14:10:29	8.71
121	25	17	14	69.00	\N	2026-04-22	2026-04-17 14:10:29	2026-04-17 14:10:29	17.00
122	26	1	5	39.00	\N	2026-08-29	2026-03-27 14:10:29	2026-03-27 14:10:29	11.57
123	26	3	10	42.00	\N	2026-09-06	2026-04-29 14:10:29	2026-04-29 14:10:29	17.52
124	26	16	2	43.00	\N	2026-07-01	2026-04-23 14:10:29	2026-04-23 14:10:29	3.35
125	26	24	11	87.00	\N	2026-06-30	2026-03-29 14:10:29	2026-03-29 14:10:29	8.84
126	27	4	19	80.00	\N	2026-06-26	2025-12-31 14:10:29	2025-12-31 14:10:29	12.24
127	27	10	5	33.00	\N	2026-07-11	2026-02-22 14:10:29	2026-02-22 14:10:29	7.80
128	27	17	16	80.00	\N	2026-08-30	2026-01-07 14:10:29	2026-01-07 14:10:29	15.80
129	27	24	2	16.00	\N	2026-07-09	2026-03-26 14:10:29	2026-03-26 14:10:29	5.85
130	27	25	7	75.00	\N	2026-08-05	2026-03-07 14:10:29	2026-03-07 14:10:29	5.22
131	28	5	13	82.00	\N	2026-06-19	2026-02-08 14:10:29	2026-02-08 14:10:29	10.88
132	28	17	11	53.00	\N	2026-07-14	2025-12-19 14:10:29	2025-12-19 14:10:29	14.40
133	28	21	15	70.00	\N	2026-08-16	2026-01-10 14:10:29	2026-01-10 14:10:29	12.32
134	28	23	9	51.00	\N	2026-06-13	2026-04-10 14:10:29	2026-04-10 14:10:29	9.18
135	29	4	19	81.00	\N	2026-07-27	2026-02-12 14:10:29	2026-02-12 14:10:29	15.84
136	29	5	3	17.00	\N	2026-09-09	2026-02-07 14:10:29	2026-02-07 14:10:29	10.56
137	29	9	5	35.00	\N	2026-08-27	2026-03-24 14:10:29	2026-03-24 14:10:29	10.22
138	29	10	3	20.00	\N	2026-05-15	2025-12-17 14:10:29	2025-12-17 14:10:29	12.30
139	29	13	15	78.00	\N	2026-09-08	2026-01-24 14:10:29	2026-01-24 14:10:29	16.53
140	29	14	22	87.00	\N	2026-06-16	2026-06-05 14:10:29	2026-06-05 14:10:29	12.25
141	29	23	7	37.00	\N	2026-07-25	2026-05-19 14:10:29	2026-05-19 14:10:29	13.86
142	31	7	12	56.00	\N	2026-07-28	2026-05-23 14:10:29	2026-05-23 14:10:29	18.06
143	31	14	6	23.00	\N	2026-05-04	2025-12-18 14:10:29	2025-12-18 14:10:29	22.25
144	31	16	3	65.00	\N	2026-04-19	2026-04-25 14:10:29	2026-04-25 14:10:29	3.40
145	32	2	6	54.00	\N	2026-09-05	2026-05-10 14:10:29	2026-05-10 14:10:29	4.40
146	32	4	22	91.00	\N	2026-05-03	2026-01-16 14:10:29	2026-01-16 14:10:29	20.16
147	32	9	1	8.00	\N	2026-06-19	2026-04-20 14:10:29	2026-04-20 14:10:29	9.24
148	32	18	2	9.00	\N	2026-08-08	2026-05-16 14:10:29	2026-05-16 14:10:29	17.64
149	33	7	13	62.00	\N	2026-06-23	2026-02-09 14:10:29	2026-02-09 14:10:29	18.48
150	33	9	11	77.00	\N	2026-05-21	2026-05-23 14:10:29	2026-05-23 14:10:29	6.02
151	33	14	9	35.00	\N	2026-05-16	2026-01-29 14:10:29	2026-01-29 14:10:29	20.50
152	33	16	3	64.00	\N	2026-06-05	2026-01-10 14:10:29	2026-01-10 14:10:29	3.35
153	33	22	13	88.00	\N	2026-06-13	2026-01-31 14:10:29	2026-01-31 14:10:29	7.95
154	34	2	3	23.00	\N	2026-06-29	2026-03-25 14:10:29	2026-03-25 14:10:29	4.95
155	34	14	21	85.00	\N	2026-05-18	2026-04-16 14:10:29	2026-04-16 14:10:29	16.25
156	34	22	7	44.00	\N	2026-06-28	2025-12-24 14:10:29	2025-12-24 14:10:29	11.85
157	35	1	10	79.00	\N	2026-06-30	2026-02-14 14:10:29	2026-02-14 14:10:29	10.53
158	35	6	1	23.00	\N	2026-08-17	2026-04-26 14:10:29	2026-04-26 14:10:29	3.40
159	35	10	2	10.00	\N	2026-07-10	2026-04-15 14:10:29	2026-04-15 14:10:29	10.05
160	35	13	6	32.00	\N	2026-06-15	2026-04-04 14:10:29	2026-04-04 14:10:29	14.25
161	35	19	4	38.00	\N	2026-08-24	2026-02-25 14:10:29	2026-02-25 14:10:29	5.90
162	36	1	1	10.00	\N	2026-07-27	2026-03-01 14:10:29	2026-03-01 14:10:29	11.44
163	36	3	15	62.00	\N	2026-08-21	2026-01-30 14:10:29	2026-01-30 14:10:29	19.92
164	36	4	16	65.00	\N	2026-08-21	2026-06-07 14:10:29	2026-06-07 14:10:29	12.00
165	36	11	6	47.00	\N	2026-06-20	2026-04-23 14:10:29	2026-04-23 14:10:29	7.93
166	36	20	10	69.00	\N	2026-07-18	2026-06-03 14:10:29	2026-06-03 14:10:29	7.05
167	37	6	2	35.00	\N	2026-08-29	2026-01-13 14:10:29	2026-01-13 14:10:29	3.60
168	37	8	8	96.00	\N	2026-07-09	2025-12-28 14:10:29	2025-12-28 14:10:29	5.52
169	37	10	12	81.00	\N	2026-06-23	2026-03-04 14:10:29	2026-03-04 14:10:29	7.20
170	37	13	5	26.00	\N	2026-08-30	2026-06-04 14:10:29	2026-06-04 14:10:29	14.25
171	37	20	9	62.00	\N	2026-08-11	2026-02-17 14:10:29	2026-02-17 14:10:29	9.60
172	37	21	22	99.00	\N	2026-08-07	2026-04-10 14:10:29	2026-04-10 14:10:29	12.98
173	37	23	17	92.00	\N	2026-08-15	2026-05-21 14:10:29	2026-05-21 14:10:29	13.14
174	38	3	8	34.00	\N	2026-05-24	2026-02-12 14:10:29	2026-02-12 14:10:29	18.72
175	38	8	8	95.00	\N	2026-06-07	2026-02-08 14:10:29	2026-02-08 14:10:29	4.56
176	38	9	3	21.00	\N	2026-08-13	2026-02-27 14:10:29	2026-02-27 14:10:29	9.10
177	38	20	5	33.00	\N	2026-08-22	2026-03-03 14:10:29	2026-03-03 14:10:29	6.60
178	39	2	6	59.00	\N	2026-07-15	2026-02-05 14:10:29	2026-02-05 14:10:29	5.50
179	39	3	8	33.00	\N	2026-06-07	2026-01-15 14:10:29	2026-01-15 14:10:29	15.36
180	39	9	10	74.00	\N	2026-05-06	2025-12-24 14:10:29	2025-12-24 14:10:29	11.62
181	39	13	16	82.00	\N	2026-07-09	2025-12-22 14:10:29	2025-12-22 14:10:29	16.53
182	39	22	2	16.00	\N	2026-08-17	2026-04-13 14:10:29	2026-04-13 14:10:29	7.20
183	39	24	6	49.00	\N	2026-08-04	2026-03-18 14:10:29	2026-03-18 14:10:29	7.54
184	2	2	6	53.00	\N	2026-04-27	2026-05-08 14:10:29	2026-05-08 14:10:29	8.69
185	2	19	0	2.00	\N	2026-08-27	2026-04-04 14:10:29	2026-04-04 14:10:29	9.00
186	2	22	2	16.00	\N	2026-06-06	2026-04-07 14:10:29	2026-04-07 14:10:29	7.80
187	2	23	17	97.00	\N	2026-06-26	2026-04-18 14:10:29	2026-04-18 14:10:29	10.98
188	2	24	9	66.00	\N	2026-07-09	2026-01-29 14:10:29	2026-01-29 14:10:29	10.01
189	9	7	16	77.00	\N	2026-05-30	2026-03-18 14:10:29	2026-03-18 14:10:29	18.69
190	9	13	17	87.00	\N	2026-07-14	2026-04-09 14:10:29	2026-04-09 14:10:29	14.63
191	9	18	13	62.00	\N	2026-05-15	2026-03-05 14:10:29	2026-03-05 14:10:29	9.87
192	9	20	6	37.00	\N	2026-08-25	2026-05-02 14:10:29	2026-05-02 14:10:29	11.25
193	20	5	3	16.00	\N	2026-05-16	2026-03-03 14:10:29	2026-03-03 14:10:29	11.84
194	20	8	1	17.00	\N	2026-08-06	2026-04-21 14:10:29	2026-04-21 14:10:29	6.08
195	20	11	5	36.00	\N	2026-08-06	2026-03-22 14:10:29	2026-03-22 14:10:29	10.40
196	20	13	19	98.00	\N	2026-06-24	2026-03-13 14:10:29	2026-03-13 14:10:29	10.07
197	20	15	2	25.00	\N	2026-06-22	2025-12-16 14:10:29	2025-12-16 14:10:29	3.20
198	20	17	1	5.00	\N	2026-09-06	2026-01-02 14:10:29	2026-01-02 14:10:29	13.40
199	30	1	0	0.00	\N	2026-09-06	2026-01-30 14:10:29	2026-01-30 14:10:29	8.97
200	30	2	3	27.00	\N	2026-06-04	2026-04-08 14:10:29	2026-04-08 14:10:29	8.47
201	30	4	11	45.00	\N	2026-08-27	2026-05-31 14:10:29	2026-05-31 14:10:29	17.52
202	30	7	20	93.00	\N	2026-07-03	2026-05-27 14:10:29	2026-05-27 14:10:29	17.22
203	30	11	5	37.00	\N	2026-08-19	2026-01-07 14:10:29	2026-01-07 14:10:29	8.19
204	30	14	5	20.00	\N	2026-04-18	2026-03-23 14:10:29	2026-03-23 14:10:29	10.00
205	30	20	6	41.00	\N	2026-05-02	2026-03-26 14:10:29	2026-03-26 14:10:29	9.45
206	40	3	3	14.00	\N	2026-08-23	2026-03-24 14:10:29	2026-03-24 14:10:29	18.00
207	40	6	3	53.00	\N	2026-06-10	2026-03-18 14:10:29	2026-03-18 14:10:29	2.05
208	40	21	15	66.00	\N	2026-06-09	2026-03-02 14:10:29	2026-03-02 14:10:29	14.08
209	41	7	10	49.00	\N	2026-07-17	2026-02-05 14:10:29	2026-02-05 14:10:29	10.29
210	41	14	14	56.00	\N	2026-08-19	2026-01-02 14:10:29	2026-01-02 14:10:29	17.50
211	41	18	10	46.00	\N	2026-07-02	2026-01-28 14:10:29	2026-01-28 14:10:29	15.96
212	41	22	7	48.00	\N	2026-09-04	2025-12-29 14:10:29	2025-12-29 14:10:29	10.95
213	42	5	13	79.00	\N	2026-07-12	2026-01-31 14:10:29	2026-01-31 14:10:29	9.92
214	42	9	12	88.00	\N	2026-08-08	2026-05-10 14:10:29	2026-05-10 14:10:29	12.04
215	42	13	7	38.00	\N	2026-08-09	2026-05-21 14:10:29	2026-05-21 14:10:29	15.96
216	42	17	7	33.00	\N	2026-07-20	2026-03-15 14:10:29	2026-03-15 14:10:29	13.60
217	43	9	9	61.00	\N	2026-07-26	2025-12-30 14:10:29	2025-12-30 14:10:29	10.22
218	43	11	9	66.00	\N	2026-04-30	2026-03-11 14:10:29	2026-03-11 14:10:29	11.18
219	43	15	0	3.00	\N	2026-08-27	2026-04-21 14:10:29	2026-04-21 14:10:29	5.36
220	43	17	4	20.00	\N	2026-06-05	2026-03-21 14:10:29	2026-03-21 14:10:29	12.60
221	43	18	4	20.00	\N	2026-08-23	2026-01-31 14:10:29	2026-01-31 14:10:29	18.90
222	43	23	8	45.00	\N	2026-08-14	2026-03-20 14:10:29	2026-03-20 14:10:29	11.34
223	43	24	3	25.00	\N	2026-08-21	2026-05-29 14:10:29	2026-05-29 14:10:29	9.75
224	44	5	4	24.00	\N	2026-05-13	2026-05-03 14:10:29	2026-05-03 14:10:29	9.60
225	44	15	5	63.00	\N	2026-09-08	2026-04-29 14:10:29	2026-04-29 14:10:29	5.84
226	44	21	14	65.00	\N	2026-08-18	2026-01-20 14:10:29	2026-01-20 14:10:29	10.78
227	45	5	16	97.00	\N	2026-07-15	2026-04-22 14:10:29	2026-04-22 14:10:29	10.40
228	45	6	2	31.00	\N	2026-08-17	2026-04-06 14:10:29	2026-04-06 14:10:29	3.00
229	45	10	4	26.00	\N	2026-07-18	2026-02-17 14:10:29	2026-02-17 14:10:29	6.15
230	45	13	5	26.00	\N	2026-06-21	2026-04-27 14:10:29	2026-04-27 14:10:29	8.55
231	46	1	2	13.00	\N	2026-04-26	2026-03-17 14:10:29	2026-03-17 14:10:29	5.72
232	46	8	0	4.00	\N	2026-07-28	2026-01-22 14:10:29	2026-01-22 14:10:29	7.12
233	46	12	5	28.00	\N	2026-08-27	2026-05-06 14:10:29	2026-05-06 14:10:29	12.92
234	46	22	9	60.00	\N	2026-04-23	2026-03-15 14:10:29	2026-03-15 14:10:29	11.55
235	47	7	13	63.00	\N	2026-07-13	2026-03-13 14:10:29	2026-03-13 14:10:29	18.69
236	47	9	3	22.00	\N	2026-08-21	2026-01-18 14:10:29	2026-01-18 14:10:29	7.70
237	47	11	12	89.00	\N	2026-09-03	2026-03-11 14:10:29	2026-03-11 14:10:29	7.67
238	47	12	15	77.00	\N	2026-05-20	2025-12-15 14:10:29	2025-12-15 14:10:29	13.68
239	47	17	14	68.00	\N	2026-08-29	2026-02-27 14:10:29	2026-02-27 14:10:29	11.00
240	47	20	12	79.00	\N	2026-06-19	2026-03-01 14:10:29	2026-03-01 14:10:29	9.60
241	47	23	3	14.00	\N	2026-07-28	2026-03-18 14:10:29	2026-03-18 14:10:29	13.50
242	48	5	0	3.00	\N	2026-06-16	2026-02-05 14:10:29	2026-02-05 14:10:29	13.28
243	48	7	20	96.00	\N	2026-08-19	2026-03-17 14:10:29	2026-03-17 14:10:29	10.50
244	48	15	5	67.00	\N	2026-08-04	2025-12-26 14:10:29	2025-12-26 14:10:29	3.60
245	48	18	13	61.00	\N	2026-07-31	2026-05-13 14:10:29	2026-05-13 14:10:29	15.33
246	49	3	18	75.00	\N	2026-08-17	2026-05-11 14:10:29	2026-05-11 14:10:29	19.68
247	49	13	13	71.00	\N	2026-09-09	2026-04-15 14:10:29	2026-04-15 14:10:29	14.06
248	49	21	13	61.00	\N	2026-08-21	2025-12-15 14:10:29	2025-12-15 14:10:29	17.16
249	50	5	4	25.00	\N	2026-07-06	2026-04-27 14:10:29	2026-04-27 14:10:29	10.88
250	50	11	11	82.00	\N	2026-05-10	2026-03-01 14:10:29	2026-03-01 14:10:29	11.70
251	50	16	0	9.00	\N	2026-06-15	2026-01-10 14:10:29	2026-01-10 14:10:29	2.45
252	51	9	11	79.00	\N	2026-08-07	2026-05-22 14:10:29	2026-05-22 14:10:29	11.20
253	51	14	7	27.00	\N	2026-07-11	2026-02-28 14:10:29	2026-02-28 14:10:29	19.25
254	51	21	4	18.00	\N	2026-08-19	2026-02-03 14:10:29	2026-02-03 14:10:29	17.82
255	51	23	18	98.00	\N	2026-04-21	2025-12-15 14:10:29	2025-12-15 14:10:29	13.50
256	52	1	7	56.00	\N	2026-08-22	2026-05-22 14:10:29	2026-05-22 14:10:29	8.71
257	52	4	12	48.00	\N	2026-06-30	2026-04-02 14:10:29	2026-04-02 14:10:29	11.04
258	52	15	5	68.00	\N	2026-08-13	2025-12-29 14:10:29	2025-12-29 14:10:29	3.60
259	52	19	2	17.00	\N	2026-06-20	2026-06-09 14:10:29	2026-06-09 14:10:29	5.90
260	52	20	9	60.00	\N	2026-08-09	2026-01-10 14:10:29	2026-01-10 14:10:29	11.25
261	52	21	10	45.00	\N	2026-06-04	2025-12-20 14:10:29	2025-12-20 14:10:29	13.20
262	53	4	2	9.00	\N	2026-07-22	2026-04-25 14:10:29	2026-04-25 14:10:29	18.96
263	53	5	7	41.00	\N	2026-06-10	2026-03-19 14:10:29	2026-03-19 14:10:29	9.76
264	53	11	7	55.00	\N	2026-05-18	2026-02-22 14:10:29	2026-02-22 14:10:29	11.44
265	53	16	2	48.00	\N	2026-07-23	2026-06-06 14:10:29	2026-06-06 14:10:29	3.70
266	53	18	14	66.00	\N	2026-08-08	2026-05-13 14:10:29	2026-05-13 14:10:29	15.12
267	53	22	14	90.00	\N	2026-09-02	2026-01-13 14:10:29	2026-01-13 14:10:29	10.20
268	54	2	6	55.00	\N	2026-08-26	2026-04-05 14:10:29	2026-04-05 14:10:29	9.35
269	54	9	13	93.00	\N	2026-08-26	2026-04-01 14:10:29	2026-04-01 14:10:29	8.26
270	54	10	8	56.00	\N	2026-04-18	2026-05-04 14:10:29	2026-05-04 14:10:29	6.00
271	54	11	5	38.00	\N	2026-06-26	2026-06-09 14:10:29	2026-06-09 14:10:29	9.23
272	54	20	12	78.00	\N	2026-07-25	2026-05-29 14:10:29	2026-05-29 14:10:29	9.30
273	54	25	0	3.00	\N	2026-08-15	2026-03-05 14:10:29	2026-03-05 14:10:29	4.14
274	55	3	6	24.00	\N	2026-06-21	2026-01-26 14:10:29	2026-01-26 14:10:29	16.56
275	55	4	21	88.00	\N	2026-06-22	2025-12-30 14:10:29	2025-12-30 14:10:29	17.76
276	55	7	1	5.00	\N	2026-07-20	2026-02-17 14:10:29	2026-02-17 14:10:29	15.12
277	55	12	7	38.00	\N	2026-06-13	2026-04-23 14:10:29	2026-04-23 14:10:29	15.96
278	55	17	5	25.00	\N	2026-06-26	2026-05-08 14:10:29	2026-05-08 14:10:29	10.80
279	55	23	16	90.00	\N	2026-06-06	2026-05-05 14:10:29	2026-05-05 14:10:29	13.50
280	56	1	10	79.00	\N	2026-07-22	2025-12-16 14:10:29	2025-12-16 14:10:29	9.36
281	56	10	10	64.00	\N	2026-08-19	2026-05-28 14:10:29	2026-05-28 14:10:29	8.10
282	56	16	2	46.00	\N	2026-07-20	2026-04-12 14:10:29	2026-04-12 14:10:29	3.40
283	56	17	17	86.00	\N	2026-07-29	2026-04-08 14:10:29	2026-04-08 14:10:29	17.00
284	56	23	17	93.00	\N	2026-08-01	2026-05-02 14:10:29	2026-05-02 14:10:29	7.74
285	57	1	6	44.00	\N	2026-07-27	2026-01-10 14:10:29	2026-01-10 14:10:29	7.28
286	57	7	19	91.00	\N	2026-05-17	2026-01-18 14:10:29	2026-01-18 14:10:29	13.23
287	57	11	8	60.00	\N	2026-09-03	2026-05-15 14:10:29	2026-05-15 14:10:29	8.71
288	57	13	3	17.00	\N	2026-07-03	2026-03-23 14:10:29	2026-03-23 14:10:29	15.96
289	57	16	4	77.00	\N	2026-07-30	2026-05-25 14:10:29	2026-05-25 14:10:29	3.30
290	57	23	0	1.00	\N	2026-04-16	2026-04-02 14:10:29	2026-04-02 14:10:29	7.20
291	58	5	5	33.00	\N	2026-06-26	2026-01-08 14:10:29	2026-01-08 14:10:29	14.08
292	58	6	4	75.00	\N	2026-08-18	2026-01-25 14:10:29	2026-01-25 14:10:29	2.15
293	58	8	8	97.00	\N	2026-05-26	2026-02-16 14:10:29	2026-02-16 14:10:29	3.68
294	58	14	20	80.00	\N	2026-08-21	2026-05-25 14:10:29	2026-05-25 14:10:29	17.25
295	58	19	3	29.00	\N	2026-04-20	2026-01-14 14:10:29	2026-01-14 14:10:29	6.10
296	59	13	7	37.00	\N	2026-05-24	2026-06-06 14:10:29	2026-06-06 14:10:29	8.93
297	59	17	11	56.00	\N	2026-04-18	2026-03-24 14:10:29	2026-03-24 14:10:29	8.40
298	59	18	6	28.00	\N	2026-04-20	2026-01-18 14:10:29	2026-01-18 14:10:29	11.55
299	60	1	6	48.00	\N	2026-07-15	2026-02-20 14:10:29	2026-02-20 14:10:29	9.36
300	60	5	8	53.00	\N	2026-09-09	2026-02-25 14:10:29	2026-02-25 14:10:29	9.28
301	60	8	3	34.00	\N	2026-08-16	2026-05-19 14:10:29	2026-05-19 14:10:29	6.16
302	60	9	11	77.00	\N	2026-07-16	2026-06-02 14:10:29	2026-06-02 14:10:29	5.60
303	60	22	7	44.00	\N	2026-08-10	2026-01-30 14:10:29	2026-01-30 14:10:29	6.30
304	61	1	12	94.00	\N	2026-04-24	2025-12-31 14:10:29	2025-12-31 14:10:29	7.28
305	61	2	0	1.00	\N	2026-07-30	2026-05-21 14:10:29	2026-05-21 14:10:29	6.27
306	61	24	10	79.00	\N	2026-08-15	2025-12-13 14:10:29	2025-12-13 14:10:29	5.85
\.


--
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.failed_jobs (id, uuid, connection, queue, payload, exception, failed_at) FROM stdin;
\.


--
-- Data for Name: job_batches; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.job_batches (id, name, total_jobs, pending_jobs, failed_jobs, failed_job_ids, options, cancelled_at, created_at, finished_at) FROM stdin;
\.


--
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.jobs (id, queue, payload, attempts, reserved_at, available_at, created_at) FROM stdin;
\.


--
-- Data for Name: learning_activities; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.learning_activities (id, user_id, type, duration_minutes, occurred_at, created_at, updated_at) FROM stdin;
1	1	course_started	64	2026-04-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
2	1	lesson_completed	56	2026-03-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
3	1	assessment_submitted	68	2026-02-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
4	1	session	40	2026-03-31 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
5	1	course_started	76	2026-04-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
6	1	lesson_completed	111	2026-01-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
7	1	course_started	60	2026-01-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
8	1	session	5	2026-05-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
9	1	course_started	47	2026-02-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
10	1	lesson_completed	32	2026-05-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
11	1	assessment_submitted	113	2026-03-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
12	1	session	109	2026-03-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
13	1	session	12	2025-12-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
14	1	course_started	99	2026-05-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
15	1	session	70	2026-05-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
16	1	lesson_completed	119	2025-12-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
17	1	course_started	77	2026-05-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
18	1	assessment_submitted	65	2026-03-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
19	1	session	74	2026-05-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
20	1	course_started	80	2026-02-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
21	1	course_started	55	2026-04-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
22	1	session	44	2026-04-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
23	1	lesson_completed	52	2026-01-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
24	1	session	19	2026-02-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
25	1	course_started	21	2026-05-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
26	1	assessment_submitted	54	2026-05-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
27	1	assessment_submitted	105	2025-12-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
28	1	lesson_completed	71	2026-04-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
29	1	lesson_completed	58	2026-04-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
30	1	lesson_completed	11	2025-12-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
31	1	course_started	78	2025-12-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
32	1	course_started	104	2025-12-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
33	1	lesson_completed	25	2026-03-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
34	1	lesson_completed	104	2026-05-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
35	1	lesson_completed	52	2026-01-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
36	1	assessment_submitted	16	2026-01-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
37	1	session	64	2026-05-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
38	1	course_started	65	2026-05-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
39	1	session	38	2025-12-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
40	1	assessment_submitted	16	2026-01-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
41	1	lesson_completed	56	2026-01-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
42	1	lesson_completed	26	2026-06-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
43	1	assessment_submitted	80	2026-04-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
44	1	assessment_submitted	24	2026-04-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
45	1	lesson_completed	26	2026-01-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
46	1	lesson_completed	9	2026-01-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
47	3	course_started	101	2026-04-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
48	3	session	51	2026-03-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
49	3	assessment_submitted	31	2026-01-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
50	3	lesson_completed	80	2026-05-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
51	3	session	47	2026-02-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
52	3	lesson_completed	81	2026-05-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
53	3	assessment_submitted	57	2026-04-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
54	3	session	57	2026-02-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
55	3	lesson_completed	41	2026-03-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
56	3	lesson_completed	21	2026-02-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
57	3	session	49	2026-05-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
58	3	course_started	56	2026-02-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
59	3	session	48	2026-02-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
60	3	lesson_completed	76	2026-06-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
61	3	course_started	12	2026-05-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
62	3	session	72	2026-01-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
63	3	assessment_submitted	39	2026-04-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
64	3	course_started	110	2026-04-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
65	3	lesson_completed	120	2026-05-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
66	3	course_started	16	2026-04-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
67	4	lesson_completed	105	2026-06-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
68	4	lesson_completed	54	2026-04-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
69	4	assessment_submitted	104	2026-01-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
70	4	session	76	2026-01-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
71	4	course_started	65	2026-05-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
72	4	session	80	2026-03-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
73	4	course_started	62	2026-01-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
74	4	session	99	2026-03-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
75	4	session	20	2026-05-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
76	4	assessment_submitted	70	2026-01-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
77	4	assessment_submitted	12	2026-04-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
78	4	assessment_submitted	117	2026-03-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
79	4	lesson_completed	38	2026-03-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
80	4	lesson_completed	49	2025-12-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
81	4	course_started	84	2025-12-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
82	4	session	70	2026-01-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
83	4	session	101	2026-05-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
84	4	course_started	39	2026-02-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
85	4	assessment_submitted	16	2026-03-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
86	4	course_started	39	2026-01-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
87	4	session	10	2026-01-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
88	4	course_started	108	2026-03-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
89	5	session	98	2026-02-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
90	5	session	118	2026-04-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
91	5	assessment_submitted	96	2025-12-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
92	5	lesson_completed	108	2026-05-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
93	5	session	67	2025-12-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
94	5	assessment_submitted	84	2026-01-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
95	5	course_started	68	2026-04-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
96	5	session	29	2026-01-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
97	5	course_started	53	2026-05-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
98	5	session	70	2026-02-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
99	5	session	21	2026-03-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
100	5	course_started	82	2026-04-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
101	5	session	51	2026-02-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
102	5	session	116	2026-06-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
103	5	course_started	80	2026-06-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
104	5	lesson_completed	47	2026-05-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
105	5	assessment_submitted	62	2026-05-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
106	5	session	55	2026-04-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
107	5	assessment_submitted	40	2026-02-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
108	5	session	94	2025-12-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
109	5	course_started	15	2026-01-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
110	5	course_started	16	2026-02-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
111	5	course_started	53	2026-02-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
112	5	lesson_completed	53	2026-02-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
113	6	assessment_submitted	87	2026-04-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
114	6	course_started	10	2026-03-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
115	6	assessment_submitted	88	2026-02-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
116	6	lesson_completed	112	2026-05-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
117	6	session	95	2026-02-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
118	6	course_started	105	2026-01-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
119	6	lesson_completed	6	2026-05-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
120	6	course_started	35	2026-04-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
121	6	course_started	13	2026-02-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
122	6	assessment_submitted	54	2026-05-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
123	6	lesson_completed	104	2026-05-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
124	6	session	5	2025-12-31 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
125	6	assessment_submitted	30	2026-01-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
126	6	assessment_submitted	84	2026-01-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
127	6	lesson_completed	59	2026-02-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
128	6	assessment_submitted	64	2026-03-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
129	6	assessment_submitted	73	2026-03-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
130	6	session	54	2026-05-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
131	6	lesson_completed	111	2026-05-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
132	6	session	104	2026-04-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
133	6	session	65	2026-01-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
134	6	lesson_completed	7	2025-12-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
135	6	session	117	2026-01-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
136	6	assessment_submitted	84	2026-04-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
137	6	lesson_completed	39	2026-02-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
138	6	course_started	35	2026-02-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
139	6	lesson_completed	72	2026-05-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
140	6	course_started	84	2025-12-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
141	6	session	96	2026-02-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
142	6	lesson_completed	16	2025-12-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
143	6	session	72	2026-05-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
144	6	lesson_completed	75	2026-01-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
145	6	session	30	2026-01-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
146	6	assessment_submitted	7	2026-03-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
147	6	session	36	2026-03-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
148	6	lesson_completed	114	2025-12-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
149	6	assessment_submitted	38	2026-04-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
150	6	course_started	59	2026-04-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
151	6	lesson_completed	119	2026-03-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
152	6	course_started	105	2026-05-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
153	6	course_started	53	2025-12-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
154	6	course_started	60	2026-03-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
155	6	course_started	28	2026-01-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
156	6	session	115	2025-12-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
157	6	lesson_completed	7	2026-02-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
158	6	course_started	98	2025-12-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
159	6	course_started	77	2026-01-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
160	7	session	21	2026-04-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
161	7	lesson_completed	80	2026-05-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
162	7	session	46	2026-02-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
163	7	lesson_completed	36	2026-05-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
164	7	lesson_completed	84	2026-05-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
165	7	session	114	2025-12-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
166	7	course_started	42	2026-03-31 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
167	7	course_started	119	2026-05-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
168	7	course_started	16	2026-05-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
169	7	assessment_submitted	19	2026-04-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
170	7	course_started	81	2026-03-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
171	7	course_started	40	2026-03-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
172	7	course_started	93	2026-03-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
173	7	lesson_completed	89	2026-05-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
174	7	assessment_submitted	75	2026-03-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
175	7	assessment_submitted	28	2026-05-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
176	7	session	21	2026-01-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
177	7	assessment_submitted	101	2026-02-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
178	7	session	62	2026-05-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
179	7	course_started	63	2026-04-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
180	7	assessment_submitted	117	2025-12-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
181	7	session	71	2026-02-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
182	7	assessment_submitted	63	2026-04-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
183	7	course_started	9	2026-04-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
184	7	lesson_completed	12	2026-04-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
185	7	lesson_completed	109	2026-01-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
186	7	lesson_completed	17	2026-04-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
187	7	assessment_submitted	78	2026-05-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
188	7	lesson_completed	94	2025-12-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
189	7	session	74	2026-02-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
190	8	lesson_completed	58	2025-12-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
191	8	course_started	28	2026-01-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
192	8	assessment_submitted	82	2025-12-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
193	8	course_started	60	2026-02-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
194	8	assessment_submitted	13	2026-05-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
195	8	session	104	2026-04-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
196	8	assessment_submitted	10	2026-02-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
197	8	course_started	77	2026-03-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
198	8	session	69	2026-03-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
199	8	assessment_submitted	58	2026-04-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
200	8	assessment_submitted	9	2026-04-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
201	8	course_started	8	2026-05-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
202	8	course_started	36	2026-04-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
203	8	lesson_completed	112	2025-12-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
204	8	course_started	29	2026-01-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
205	8	assessment_submitted	21	2026-05-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
206	8	assessment_submitted	117	2026-02-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
207	8	course_started	28	2026-02-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
208	8	lesson_completed	76	2026-04-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
209	8	lesson_completed	96	2026-04-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
210	8	assessment_submitted	45	2026-04-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
211	8	course_started	120	2026-05-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
212	8	course_started	45	2026-05-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
213	8	lesson_completed	64	2026-05-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
214	8	assessment_submitted	52	2026-03-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
215	8	assessment_submitted	108	2026-01-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
216	8	lesson_completed	17	2026-02-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
217	8	course_started	20	2026-02-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
218	8	session	42	2026-02-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
219	8	course_started	84	2026-03-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
220	8	lesson_completed	34	2026-03-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
221	8	assessment_submitted	26	2026-05-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
222	8	assessment_submitted	44	2026-06-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
223	8	session	51	2026-05-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
224	8	session	34	2026-02-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
225	8	course_started	61	2026-05-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
226	8	assessment_submitted	86	2026-01-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
227	8	lesson_completed	9	2026-01-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
228	8	lesson_completed	16	2026-02-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
229	8	course_started	74	2026-03-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
230	8	session	82	2026-05-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
231	8	course_started	100	2026-02-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
232	10	session	58	2026-02-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
233	10	course_started	84	2026-02-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
234	10	lesson_completed	87	2026-02-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
235	10	course_started	94	2026-02-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
236	10	assessment_submitted	114	2026-01-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
237	10	course_started	103	2026-01-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
238	10	course_started	44	2026-04-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
239	10	session	61	2026-05-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
240	10	lesson_completed	76	2026-01-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
241	10	course_started	56	2025-12-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
242	10	course_started	86	2026-01-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
243	10	session	77	2026-02-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
244	10	session	5	2026-02-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
245	10	session	92	2026-02-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
246	10	assessment_submitted	17	2026-05-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
247	10	session	83	2026-06-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
248	10	session	112	2026-04-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
249	10	session	54	2026-04-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
250	10	assessment_submitted	87	2026-02-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
251	10	session	40	2026-02-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
252	10	lesson_completed	93	2026-01-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
253	10	assessment_submitted	76	2026-01-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
254	10	lesson_completed	26	2026-03-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
255	10	assessment_submitted	115	2025-12-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
256	10	lesson_completed	21	2026-02-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
257	10	session	7	2026-04-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
258	10	session	68	2026-03-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
259	10	assessment_submitted	109	2026-03-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
260	10	assessment_submitted	106	2026-05-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
261	10	lesson_completed	118	2026-04-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
262	10	lesson_completed	54	2026-05-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
263	10	lesson_completed	74	2026-05-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
264	10	session	15	2026-02-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
265	10	session	100	2026-05-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
266	10	lesson_completed	40	2026-03-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
267	10	lesson_completed	88	2026-04-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
268	11	lesson_completed	98	2026-05-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
269	11	lesson_completed	83	2026-02-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
270	11	lesson_completed	100	2026-04-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
271	11	course_started	67	2026-03-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
272	11	assessment_submitted	67	2026-04-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
273	11	lesson_completed	63	2026-04-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
274	11	assessment_submitted	22	2026-04-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
275	11	course_started	96	2025-12-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
276	11	course_started	68	2026-03-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
277	11	course_started	16	2026-01-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
278	11	session	29	2026-05-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
279	11	session	43	2026-02-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
280	11	course_started	93	2026-02-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
281	11	assessment_submitted	37	2026-05-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
282	11	course_started	69	2026-02-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
283	11	session	46	2026-05-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
284	11	course_started	42	2026-05-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
285	11	assessment_submitted	16	2026-04-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
286	11	assessment_submitted	89	2026-01-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
287	11	session	19	2026-03-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
288	11	lesson_completed	70	2026-02-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
289	11	course_started	23	2026-04-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
290	11	session	59	2026-03-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
291	11	session	21	2026-01-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
292	11	lesson_completed	25	2026-04-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
293	11	session	82	2026-01-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
294	11	course_started	20	2026-06-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
295	11	session	101	2026-03-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
296	11	assessment_submitted	104	2026-02-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
297	11	assessment_submitted	54	2026-02-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
298	12	lesson_completed	55	2026-01-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
299	12	session	41	2025-12-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
300	12	session	15	2026-01-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
301	12	assessment_submitted	38	2026-04-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
302	12	lesson_completed	40	2026-05-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
303	12	lesson_completed	74	2026-05-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
304	12	lesson_completed	92	2026-05-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
305	12	lesson_completed	12	2026-03-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
306	12	session	80	2026-06-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
307	12	course_started	90	2026-03-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
308	12	course_started	119	2026-06-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
309	12	lesson_completed	47	2026-05-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
310	12	lesson_completed	55	2026-03-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
311	12	lesson_completed	78	2026-05-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
312	12	course_started	81	2026-01-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
313	12	assessment_submitted	62	2026-04-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
314	12	assessment_submitted	101	2026-06-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
315	12	assessment_submitted	89	2026-05-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
316	12	course_started	111	2026-02-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
317	12	lesson_completed	83	2026-04-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
318	12	lesson_completed	33	2026-02-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
319	12	course_started	52	2026-03-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
320	12	assessment_submitted	54	2026-03-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
321	12	lesson_completed	14	2026-03-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
322	12	course_started	72	2026-03-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
323	12	course_started	95	2025-12-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
324	12	assessment_submitted	83	2026-03-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
325	12	course_started	56	2026-05-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
326	12	course_started	25	2026-04-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
327	12	course_started	17	2026-03-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
328	12	session	5	2026-01-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
329	12	course_started	92	2026-04-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
330	12	lesson_completed	47	2026-04-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
331	12	lesson_completed	19	2026-05-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
332	12	assessment_submitted	104	2026-05-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
333	12	course_started	54	2026-01-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
334	12	course_started	79	2026-05-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
335	12	lesson_completed	18	2026-03-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
336	12	session	15	2025-12-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
337	12	assessment_submitted	19	2026-05-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
338	12	session	90	2026-03-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
339	12	course_started	52	2026-03-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
340	12	course_started	109	2026-05-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
341	12	session	11	2026-05-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
342	12	assessment_submitted	43	2026-02-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
343	12	course_started	105	2026-05-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
344	12	course_started	115	2026-03-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
345	12	assessment_submitted	28	2025-12-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
346	12	lesson_completed	87	2026-02-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
347	12	course_started	54	2026-01-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
348	12	course_started	58	2026-01-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
349	12	assessment_submitted	115	2026-04-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
350	12	lesson_completed	92	2026-03-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
351	12	assessment_submitted	114	2026-04-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
352	12	lesson_completed	73	2026-06-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
353	13	course_started	116	2026-03-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
354	13	assessment_submitted	120	2026-04-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
355	13	session	28	2026-05-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
356	13	lesson_completed	31	2026-04-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
357	13	lesson_completed	79	2025-12-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
358	13	lesson_completed	7	2026-02-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
359	13	session	9	2026-04-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
360	13	session	19	2026-01-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
361	13	assessment_submitted	74	2026-01-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
362	13	course_started	52	2026-01-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
363	13	assessment_submitted	62	2026-05-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
364	13	lesson_completed	116	2026-02-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
365	13	lesson_completed	61	2026-02-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
366	13	course_started	80	2026-02-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
367	13	session	40	2025-12-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
368	13	assessment_submitted	21	2026-03-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
369	13	assessment_submitted	5	2026-01-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
370	13	assessment_submitted	58	2026-04-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
371	13	course_started	116	2026-02-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
372	13	session	113	2026-05-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
373	13	session	67	2026-05-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
374	13	course_started	107	2026-03-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
375	13	course_started	114	2026-01-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
376	13	assessment_submitted	72	2026-04-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
377	13	session	56	2026-03-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
378	13	session	105	2026-04-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
379	13	assessment_submitted	94	2026-02-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
380	13	lesson_completed	73	2026-01-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
381	13	assessment_submitted	113	2026-02-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
382	13	course_started	90	2026-06-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
383	13	assessment_submitted	67	2026-04-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
384	13	lesson_completed	6	2026-01-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
385	13	assessment_submitted	100	2026-04-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
386	13	course_started	7	2026-05-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
387	13	lesson_completed	99	2026-01-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
388	13	lesson_completed	95	2026-01-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
389	13	course_started	28	2026-01-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
390	13	session	36	2026-01-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
391	14	course_started	21	2026-06-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
392	14	session	58	2026-02-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
393	14	course_started	37	2026-01-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
394	14	assessment_submitted	84	2026-05-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
395	14	lesson_completed	95	2026-03-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
396	14	course_started	111	2026-03-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
397	14	assessment_submitted	35	2026-03-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
398	14	course_started	86	2025-12-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
399	14	lesson_completed	75	2026-05-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
400	14	lesson_completed	56	2026-05-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
401	14	course_started	33	2026-06-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
402	14	lesson_completed	103	2025-12-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
403	14	session	60	2026-05-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
404	14	lesson_completed	103	2025-12-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
405	14	assessment_submitted	37	2025-12-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
406	14	assessment_submitted	20	2026-02-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
407	14	course_started	20	2026-05-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
408	14	course_started	82	2026-02-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
409	14	assessment_submitted	83	2026-02-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
410	14	course_started	30	2026-01-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
411	14	lesson_completed	30	2026-01-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
412	14	course_started	34	2026-03-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
413	14	course_started	108	2026-05-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
414	14	lesson_completed	111	2025-12-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
415	14	lesson_completed	58	2026-01-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
416	14	session	76	2025-12-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
417	14	session	47	2026-06-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
418	14	lesson_completed	86	2026-01-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
419	14	session	61	2026-05-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
420	14	course_started	24	2026-03-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
421	14	course_started	41	2026-03-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
422	14	assessment_submitted	38	2026-01-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
423	14	assessment_submitted	40	2026-01-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
424	14	course_started	84	2026-02-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
425	14	session	35	2026-03-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
426	14	assessment_submitted	115	2026-04-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
427	14	assessment_submitted	100	2026-06-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
428	14	course_started	69	2026-06-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
429	14	lesson_completed	51	2026-06-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
430	14	lesson_completed	75	2026-03-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
431	14	assessment_submitted	70	2025-12-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
432	14	assessment_submitted	9	2026-04-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
433	14	lesson_completed	8	2025-12-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
434	14	lesson_completed	69	2026-04-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
435	15	course_started	40	2026-04-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
436	15	lesson_completed	38	2025-12-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
437	15	course_started	119	2026-03-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
438	15	lesson_completed	75	2025-12-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
439	15	lesson_completed	109	2026-03-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
440	15	lesson_completed	57	2026-02-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
441	15	lesson_completed	120	2026-01-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
442	15	course_started	83	2026-05-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
443	15	lesson_completed	76	2026-04-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
444	15	session	52	2026-02-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
445	15	session	58	2026-01-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
446	15	course_started	96	2025-12-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
447	15	course_started	102	2026-01-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
448	15	lesson_completed	97	2026-05-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
449	15	course_started	31	2026-05-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
450	15	course_started	98	2026-04-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
451	15	lesson_completed	98	2026-02-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
452	15	course_started	29	2026-04-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
453	15	course_started	88	2026-01-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
454	15	session	73	2026-04-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
455	15	lesson_completed	64	2026-02-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
456	15	assessment_submitted	87	2026-04-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
457	15	session	21	2026-02-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
458	15	assessment_submitted	61	2026-04-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
459	15	assessment_submitted	26	2025-12-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
460	15	course_started	51	2026-03-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
461	15	lesson_completed	28	2026-03-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
462	15	lesson_completed	93	2025-12-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
463	15	assessment_submitted	64	2026-03-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
464	15	session	66	2026-02-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
465	15	session	64	2026-02-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
466	15	session	50	2026-01-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
467	15	session	39	2026-05-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
468	15	lesson_completed	49	2026-02-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
469	16	session	96	2026-03-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
470	16	course_started	52	2026-05-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
471	16	course_started	56	2026-04-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
472	16	lesson_completed	99	2026-02-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
473	16	assessment_submitted	25	2026-02-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
474	16	course_started	49	2026-04-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
475	16	assessment_submitted	54	2026-05-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
476	16	lesson_completed	59	2026-02-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
477	16	lesson_completed	40	2026-02-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
478	16	lesson_completed	35	2026-05-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
479	16	session	107	2026-01-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
480	16	lesson_completed	29	2026-06-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
481	16	course_started	40	2026-01-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
482	16	lesson_completed	11	2026-04-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
483	16	lesson_completed	104	2026-02-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
484	16	course_started	36	2026-02-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
485	16	lesson_completed	21	2026-05-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
486	16	session	17	2026-02-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
487	16	session	44	2026-05-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
488	16	course_started	46	2026-03-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
489	16	assessment_submitted	76	2026-03-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
490	16	assessment_submitted	67	2026-03-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
491	17	session	32	2026-03-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
492	17	course_started	81	2026-04-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
493	17	session	72	2026-01-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
494	17	assessment_submitted	67	2026-01-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
495	17	lesson_completed	94	2026-04-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
496	17	session	33	2026-03-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
497	17	session	12	2026-01-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
498	17	course_started	7	2026-02-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
499	17	lesson_completed	20	2026-04-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
500	17	lesson_completed	55	2026-04-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
501	17	course_started	99	2026-05-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
502	17	assessment_submitted	75	2026-01-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
503	17	assessment_submitted	68	2026-04-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
504	17	course_started	85	2026-01-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
505	17	assessment_submitted	51	2026-05-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
506	17	session	30	2026-01-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
507	17	course_started	60	2025-12-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
508	17	assessment_submitted	61	2026-03-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
509	17	assessment_submitted	119	2026-01-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
510	17	lesson_completed	47	2026-01-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
511	17	course_started	82	2026-02-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
512	17	course_started	59	2026-02-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
513	17	session	46	2026-05-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
514	17	course_started	9	2026-05-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
515	17	lesson_completed	90	2026-04-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
516	17	assessment_submitted	100	2026-04-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
517	17	session	70	2026-05-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
518	17	lesson_completed	112	2026-04-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
519	17	course_started	55	2026-02-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
520	17	lesson_completed	111	2026-06-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
521	17	assessment_submitted	94	2026-01-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
522	17	lesson_completed	32	2026-04-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
523	17	course_started	20	2026-05-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
524	17	lesson_completed	52	2026-01-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
525	17	session	44	2026-02-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
526	17	course_started	91	2025-12-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
527	17	course_started	28	2026-05-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
528	17	session	68	2026-04-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
529	17	assessment_submitted	70	2026-06-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
530	17	session	46	2026-05-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
531	17	assessment_submitted	66	2026-04-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
532	17	course_started	113	2026-06-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
533	17	course_started	21	2026-05-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
534	17	lesson_completed	12	2026-05-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
535	17	course_started	88	2026-05-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
536	17	session	28	2026-05-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
537	17	session	36	2026-05-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
538	17	lesson_completed	14	2025-12-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
539	17	session	50	2026-01-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
540	17	course_started	71	2026-01-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
541	17	assessment_submitted	119	2026-05-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
542	17	lesson_completed	53	2026-01-31 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
543	17	assessment_submitted	91	2026-01-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
544	17	session	8	2025-12-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
545	18	session	14	2026-02-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
546	18	course_started	30	2026-01-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
547	18	lesson_completed	82	2026-05-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
548	18	session	34	2026-05-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
549	18	lesson_completed	42	2026-03-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
550	18	session	5	2026-05-31 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
551	18	session	113	2026-02-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
552	18	lesson_completed	120	2026-05-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
553	18	session	100	2026-02-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
554	18	session	79	2026-04-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
555	18	lesson_completed	39	2026-04-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
556	18	session	40	2025-12-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
557	18	lesson_completed	29	2026-01-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
558	18	assessment_submitted	9	2026-01-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
559	18	assessment_submitted	90	2026-03-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
560	18	course_started	46	2026-01-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
561	18	session	52	2026-06-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
562	18	lesson_completed	16	2026-05-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
563	18	session	35	2026-04-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
564	18	assessment_submitted	110	2026-01-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
565	18	assessment_submitted	118	2026-05-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
566	18	lesson_completed	36	2026-04-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
567	18	course_started	66	2026-04-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
568	18	session	103	2026-04-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
569	18	session	74	2026-01-25 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
570	18	assessment_submitted	14	2026-05-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
571	19	session	113	2026-04-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
572	19	lesson_completed	114	2026-04-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
573	19	course_started	120	2026-03-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
574	19	lesson_completed	19	2026-05-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
575	19	session	93	2025-12-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
576	19	lesson_completed	115	2026-03-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
577	19	lesson_completed	96	2025-12-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
578	19	lesson_completed	58	2026-01-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
579	19	lesson_completed	61	2026-03-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
580	19	assessment_submitted	61	2026-01-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
581	19	assessment_submitted	104	2025-12-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
582	19	assessment_submitted	61	2026-03-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
583	19	lesson_completed	120	2026-02-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
584	19	course_started	103	2026-04-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
585	19	lesson_completed	56	2025-12-31 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
586	19	course_started	95	2026-06-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
587	19	course_started	114	2026-01-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
588	19	lesson_completed	86	2026-05-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
589	19	course_started	93	2026-04-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
590	19	session	29	2026-01-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
591	19	assessment_submitted	95	2026-06-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
592	19	course_started	102	2026-04-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
593	19	course_started	95	2026-03-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
594	19	session	52	2026-02-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
595	19	course_started	90	2026-03-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
596	19	course_started	23	2026-02-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
597	19	session	114	2026-01-31 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
598	19	lesson_completed	7	2026-05-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
599	19	session	6	2026-01-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
600	19	course_started	24	2026-03-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
601	19	session	23	2026-02-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
602	19	lesson_completed	54	2026-03-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
603	19	assessment_submitted	69	2025-12-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
604	19	assessment_submitted	79	2026-04-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
605	19	course_started	89	2026-03-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
606	19	session	62	2025-12-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
607	21	session	93	2025-12-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
608	21	course_started	60	2026-04-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
609	21	lesson_completed	63	2026-03-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
610	21	lesson_completed	68	2026-04-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
611	21	course_started	25	2026-03-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
612	21	assessment_submitted	120	2026-03-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
613	21	lesson_completed	60	2026-01-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
614	21	course_started	29	2026-03-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
615	21	assessment_submitted	108	2026-03-31 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
616	21	course_started	32	2026-03-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
617	21	course_started	6	2026-04-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
618	21	course_started	116	2026-03-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
619	21	assessment_submitted	40	2026-01-14 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
620	21	assessment_submitted	83	2025-12-30 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
621	21	session	22	2026-04-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
622	21	session	81	2026-05-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
623	21	session	41	2026-02-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
624	21	lesson_completed	111	2026-05-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
625	21	course_started	61	2026-04-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
626	21	lesson_completed	47	2026-02-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
627	21	session	57	2026-05-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
628	21	assessment_submitted	71	2026-04-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
629	21	course_started	36	2026-01-05 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
630	21	course_started	55	2026-05-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
631	21	lesson_completed	103	2026-03-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
632	21	assessment_submitted	56	2026-05-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
633	21	session	9	2026-01-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
634	21	lesson_completed	17	2026-06-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
635	21	assessment_submitted	57	2026-05-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
636	21	assessment_submitted	38	2026-01-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
637	21	course_started	94	2026-04-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
638	21	session	70	2026-05-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
639	21	lesson_completed	7	2026-04-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
640	21	session	50	2026-03-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
641	21	session	72	2026-04-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
642	21	course_started	54	2026-03-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
643	21	lesson_completed	65	2026-03-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
644	21	assessment_submitted	107	2026-03-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
645	21	lesson_completed	60	2026-04-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
646	21	session	28	2026-05-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
647	21	course_started	10	2025-12-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
648	21	course_started	54	2026-03-11 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
649	21	session	89	2026-03-19 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
650	21	session	22	2026-01-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
651	21	lesson_completed	116	2025-12-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
652	21	assessment_submitted	102	2026-04-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
653	21	assessment_submitted	17	2026-04-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
654	21	course_started	25	2026-03-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
655	21	assessment_submitted	65	2026-05-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
656	21	course_started	55	2026-03-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
657	21	lesson_completed	55	2026-05-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
658	21	session	35	2026-05-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
659	21	session	12	2026-04-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
660	21	course_started	42	2026-05-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
661	21	course_started	101	2025-12-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
662	21	assessment_submitted	102	2025-12-29 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
663	21	lesson_completed	12	2026-01-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
664	21	lesson_completed	99	2025-12-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
665	21	lesson_completed	27	2026-04-04 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
666	22	session	31	2026-05-12 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
667	22	assessment_submitted	57	2026-04-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
668	22	assessment_submitted	71	2026-04-27 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
669	22	lesson_completed	6	2025-12-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
670	22	session	106	2026-03-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
671	22	course_started	54	2026-02-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
672	22	session	46	2026-03-23 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
673	22	session	58	2025-12-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
674	22	assessment_submitted	15	2026-03-17 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
675	22	lesson_completed	8	2026-02-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
676	22	session	51	2025-12-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
677	22	course_started	59	2026-05-26 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
678	22	assessment_submitted	60	2026-05-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
679	22	session	69	2026-03-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
680	22	course_started	87	2025-12-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
681	22	session	81	2026-02-09 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
682	22	session	86	2026-03-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
683	22	session	16	2026-02-21 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
684	22	assessment_submitted	91	2026-05-15 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
685	22	session	89	2026-01-03 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
686	22	assessment_submitted	23	2026-02-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
687	22	course_started	10	2026-03-31 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
688	22	assessment_submitted	35	2026-02-28 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
689	22	course_started	70	2026-04-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
690	22	lesson_completed	63	2026-03-31 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
691	22	lesson_completed	33	2026-06-01 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
692	22	lesson_completed	77	2026-06-06 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
693	22	course_started	35	2026-03-16 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
694	23	lesson_completed	109	2026-05-08 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
695	23	session	39	2026-05-07 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
696	23	lesson_completed	86	2026-02-02 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
697	23	session	105	2026-01-24 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
698	23	course_started	36	2026-06-10 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
699	23	course_started	64	2026-04-22 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
700	23	course_started	79	2026-03-20 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
701	23	session	30	2026-03-18 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
702	23	assessment_submitted	48	2026-03-13 14:10:29	2026-06-11 14:10:29	2026-06-11 14:10:29
703	23	course_started	19	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
704	23	lesson_completed	80	2026-03-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
705	23	assessment_submitted	41	2026-05-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
706	23	assessment_submitted	27	2026-04-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
707	23	lesson_completed	103	2025-12-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
708	23	lesson_completed	93	2026-01-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
709	23	session	98	2026-03-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
710	23	session	78	2026-05-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
711	23	session	114	2026-04-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
712	23	lesson_completed	67	2026-02-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
713	23	assessment_submitted	47	2026-04-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
714	23	assessment_submitted	24	2026-03-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
715	23	course_started	107	2026-02-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
716	23	course_started	62	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
717	23	course_started	77	2026-01-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
718	23	assessment_submitted	105	2025-12-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
719	23	assessment_submitted	108	2026-03-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
720	23	lesson_completed	55	2026-03-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
721	23	course_started	7	2026-05-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
722	23	lesson_completed	33	2026-05-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
723	23	assessment_submitted	45	2026-02-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
724	23	session	17	2026-02-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
725	23	lesson_completed	39	2026-01-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
726	23	assessment_submitted	67	2026-05-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
727	23	lesson_completed	15	2025-12-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
728	23	assessment_submitted	28	2026-03-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
729	23	assessment_submitted	88	2026-06-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
730	23	course_started	102	2026-03-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
731	23	assessment_submitted	37	2026-05-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
732	23	session	6	2026-01-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
733	23	assessment_submitted	66	2026-05-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
734	23	lesson_completed	98	2026-04-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
735	24	assessment_submitted	87	2026-03-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
736	24	assessment_submitted	10	2026-06-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
737	24	course_started	43	2026-06-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
738	24	session	63	2026-03-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
739	24	assessment_submitted	109	2026-01-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
740	24	lesson_completed	45	2026-04-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
741	24	lesson_completed	37	2026-02-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
742	24	assessment_submitted	80	2026-05-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
743	24	session	118	2026-02-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
744	24	assessment_submitted	39	2026-05-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
745	24	assessment_submitted	41	2026-05-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
746	24	lesson_completed	50	2025-12-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
747	24	assessment_submitted	12	2026-02-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
748	24	session	84	2026-04-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
749	24	session	60	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
750	24	lesson_completed	28	2026-04-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
751	24	assessment_submitted	73	2026-02-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
752	24	assessment_submitted	49	2026-03-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
753	24	lesson_completed	8	2026-02-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
754	24	session	9	2025-12-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
755	24	assessment_submitted	20	2026-01-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
756	24	course_started	112	2026-01-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
757	24	lesson_completed	56	2026-01-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
758	24	session	33	2026-01-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
759	24	course_started	75	2026-02-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
760	24	course_started	102	2026-01-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
761	24	lesson_completed	82	2026-01-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
762	24	session	47	2025-12-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
763	24	assessment_submitted	44	2026-05-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
764	24	lesson_completed	97	2026-05-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
765	24	course_started	99	2026-02-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
766	24	session	79	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
767	24	lesson_completed	99	2026-04-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
768	24	assessment_submitted	112	2026-02-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
769	24	lesson_completed	107	2026-04-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
770	24	course_started	19	2026-03-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
771	24	lesson_completed	27	2026-03-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
772	24	assessment_submitted	52	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
773	24	lesson_completed	59	2026-03-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
774	24	course_started	71	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
775	25	assessment_submitted	24	2026-01-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
776	25	lesson_completed	110	2026-02-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
777	25	course_started	92	2026-04-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
778	25	lesson_completed	51	2026-03-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
779	25	lesson_completed	66	2026-06-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
780	25	lesson_completed	58	2025-12-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
781	25	lesson_completed	95	2026-06-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
782	25	course_started	37	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
783	25	lesson_completed	37	2026-02-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
784	25	assessment_submitted	40	2026-04-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
785	25	assessment_submitted	40	2025-12-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
786	25	assessment_submitted	114	2026-05-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
787	25	course_started	108	2025-12-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
788	25	course_started	117	2026-05-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
789	25	lesson_completed	50	2026-04-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
790	25	course_started	53	2025-12-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
791	25	lesson_completed	80	2026-03-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
792	25	lesson_completed	54	2026-06-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
793	25	session	24	2026-04-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
794	25	lesson_completed	75	2026-05-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
795	25	course_started	90	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
796	25	lesson_completed	74	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
797	25	course_started	48	2026-05-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
798	25	lesson_completed	9	2026-02-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
799	25	session	111	2026-02-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
800	25	assessment_submitted	19	2025-12-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
801	25	session	114	2026-03-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
802	25	session	109	2026-05-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
803	25	session	79	2026-01-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
804	25	assessment_submitted	97	2026-02-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
805	25	session	79	2026-01-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
806	25	assessment_submitted	22	2026-03-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
807	25	lesson_completed	8	2026-03-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
808	25	assessment_submitted	40	2026-05-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
809	25	course_started	19	2026-03-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
810	25	assessment_submitted	48	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
811	25	assessment_submitted	27	2026-03-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
812	25	lesson_completed	6	2025-12-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
813	25	session	82	2026-03-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
814	25	course_started	51	2026-02-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
815	25	assessment_submitted	33	2026-03-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
816	25	assessment_submitted	96	2025-12-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
817	25	lesson_completed	61	2026-06-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
818	26	course_started	90	2026-03-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
819	26	course_started	71	2026-05-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
820	26	session	87	2026-01-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
821	26	lesson_completed	31	2026-01-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
822	26	assessment_submitted	97	2026-02-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
823	26	assessment_submitted	86	2025-12-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
824	26	course_started	24	2026-06-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
825	26	course_started	92	2025-12-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
826	26	lesson_completed	58	2026-05-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
827	26	course_started	94	2026-04-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
828	26	course_started	109	2026-01-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
829	26	course_started	74	2026-02-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
830	26	course_started	73	2026-02-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
831	26	session	14	2026-01-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
832	26	course_started	67	2026-05-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
833	26	session	98	2026-01-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
834	26	assessment_submitted	59	2026-01-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
835	26	assessment_submitted	103	2026-04-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
836	26	session	85	2026-03-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
837	26	lesson_completed	44	2026-03-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
838	26	session	65	2026-03-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
839	26	assessment_submitted	31	2026-02-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
840	26	session	29	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
841	26	assessment_submitted	99	2026-05-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
842	26	lesson_completed	19	2026-03-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
843	26	assessment_submitted	12	2026-02-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
844	26	session	42	2026-03-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
845	26	lesson_completed	87	2026-04-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
846	26	assessment_submitted	119	2025-12-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
847	26	session	28	2026-03-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
848	26	session	33	2026-03-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
849	26	lesson_completed	92	2026-03-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
850	26	lesson_completed	14	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
851	26	session	59	2026-03-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
852	26	lesson_completed	43	2026-05-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
853	26	course_started	21	2026-02-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
854	26	session	74	2026-03-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
855	26	assessment_submitted	119	2026-01-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
856	26	session	90	2025-12-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
857	26	assessment_submitted	86	2026-05-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
858	26	lesson_completed	113	2026-01-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
859	26	lesson_completed	83	2026-06-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
860	26	assessment_submitted	46	2026-03-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
861	26	course_started	9	2026-01-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
862	26	session	56	2026-04-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
863	26	assessment_submitted	85	2026-05-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
864	26	course_started	47	2026-03-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
865	26	lesson_completed	45	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
866	27	session	22	2026-03-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
867	27	session	23	2026-03-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
868	27	assessment_submitted	70	2026-04-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
869	27	lesson_completed	9	2026-03-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
870	27	course_started	32	2026-04-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
871	27	session	114	2026-03-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
872	27	session	10	2025-12-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
873	27	lesson_completed	78	2026-05-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
874	27	session	27	2025-12-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
875	27	lesson_completed	114	2026-01-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
876	27	assessment_submitted	39	2026-01-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
877	27	assessment_submitted	116	2026-01-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
878	27	course_started	95	2026-05-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
879	27	session	43	2026-01-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
880	27	session	58	2026-04-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
881	27	session	62	2026-05-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
882	27	lesson_completed	49	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
883	27	lesson_completed	49	2026-02-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
884	27	course_started	34	2026-03-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
885	27	lesson_completed	10	2026-06-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
886	27	lesson_completed	31	2026-02-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
887	27	lesson_completed	14	2026-05-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
888	27	course_started	31	2026-05-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
889	27	lesson_completed	53	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
890	27	assessment_submitted	63	2026-06-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
891	27	course_started	63	2026-05-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
892	27	course_started	101	2026-04-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
893	27	lesson_completed	34	2026-04-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
894	27	course_started	51	2026-02-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
895	27	session	112	2025-12-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
896	27	course_started	95	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
897	27	session	90	2026-02-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
898	27	session	42	2026-05-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
899	27	assessment_submitted	115	2026-05-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
900	27	course_started	89	2026-02-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
901	27	lesson_completed	20	2026-04-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
902	27	lesson_completed	23	2026-01-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
903	27	lesson_completed	95	2026-03-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
904	27	lesson_completed	62	2026-05-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
905	27	assessment_submitted	51	2026-01-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
906	27	course_started	8	2026-06-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
907	27	session	120	2026-02-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
908	27	session	32	2026-05-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
909	27	course_started	13	2026-04-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
910	27	assessment_submitted	49	2026-05-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
911	27	assessment_submitted	68	2026-04-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
912	27	assessment_submitted	107	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
913	27	course_started	23	2026-05-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
914	27	lesson_completed	58	2026-02-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
915	27	lesson_completed	20	2026-01-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
916	27	session	111	2026-03-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
917	27	session	45	2026-05-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
918	27	course_started	118	2025-12-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
919	27	assessment_submitted	17	2026-02-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
920	27	assessment_submitted	91	2026-04-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
921	27	assessment_submitted	56	2026-04-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
922	27	session	64	2026-02-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
923	27	lesson_completed	32	2025-12-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
924	28	lesson_completed	76	2026-04-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
925	28	session	110	2026-02-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
926	28	assessment_submitted	17	2026-05-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
927	28	lesson_completed	81	2026-03-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
928	28	lesson_completed	91	2026-02-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
929	28	session	60	2026-02-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
930	28	assessment_submitted	7	2026-05-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
931	28	assessment_submitted	7	2025-12-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
932	28	lesson_completed	120	2026-03-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
933	28	session	5	2025-12-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
934	28	course_started	82	2026-05-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
935	28	session	104	2026-02-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
936	28	course_started	66	2026-04-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
937	28	session	105	2026-05-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
938	28	course_started	84	2026-05-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
939	28	assessment_submitted	107	2026-03-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
940	28	course_started	69	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
941	28	course_started	89	2026-05-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
942	28	session	102	2026-04-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
943	28	course_started	44	2026-05-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
944	28	session	45	2026-01-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
945	28	assessment_submitted	51	2026-02-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
946	28	assessment_submitted	83	2026-03-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
947	28	assessment_submitted	71	2026-05-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
948	28	lesson_completed	113	2026-01-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
949	28	session	80	2026-04-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
950	28	session	109	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
951	28	lesson_completed	40	2026-06-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
952	28	lesson_completed	83	2026-06-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
953	28	assessment_submitted	56	2026-01-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
954	28	session	24	2026-01-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
955	28	session	48	2026-03-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
956	28	session	23	2026-01-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
957	28	lesson_completed	96	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
958	28	assessment_submitted	26	2026-01-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
959	28	session	51	2025-12-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
960	28	assessment_submitted	99	2026-05-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
961	28	lesson_completed	63	2026-01-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
962	28	course_started	73	2026-04-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
963	28	course_started	112	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
964	28	assessment_submitted	31	2026-02-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
965	28	assessment_submitted	27	2026-04-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
966	28	session	97	2026-03-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
967	28	session	50	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
968	28	session	27	2026-02-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
969	28	lesson_completed	89	2026-05-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
970	28	session	91	2026-05-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
971	28	assessment_submitted	114	2026-03-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
972	28	assessment_submitted	78	2026-03-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
973	29	course_started	117	2026-05-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
974	29	course_started	49	2026-03-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
975	29	course_started	63	2026-04-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
976	29	lesson_completed	32	2026-02-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
977	29	course_started	30	2026-06-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
978	29	session	16	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
979	29	assessment_submitted	53	2025-12-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
980	29	assessment_submitted	53	2025-12-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
981	29	assessment_submitted	39	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
982	29	assessment_submitted	43	2026-03-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
983	29	assessment_submitted	89	2026-01-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
984	29	assessment_submitted	60	2026-02-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
985	29	course_started	16	2026-04-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
986	29	course_started	119	2026-04-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
987	29	assessment_submitted	39	2026-02-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
988	29	course_started	110	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
989	29	lesson_completed	30	2026-05-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
990	29	assessment_submitted	77	2026-03-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
991	29	session	119	2026-05-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
992	29	session	15	2026-01-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
993	29	session	107	2026-01-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
994	29	session	76	2026-01-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
995	29	session	87	2026-04-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
996	29	course_started	113	2026-03-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
997	29	session	95	2026-01-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
998	29	assessment_submitted	100	2026-04-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
999	29	lesson_completed	19	2026-01-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1000	29	session	64	2026-02-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1001	29	course_started	77	2026-05-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1002	29	assessment_submitted	18	2026-03-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1003	29	lesson_completed	45	2026-05-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1004	29	assessment_submitted	62	2026-05-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1005	29	lesson_completed	88	2026-02-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1006	29	course_started	72	2026-02-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1007	29	session	75	2026-02-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1008	29	course_started	23	2026-02-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1009	29	session	77	2026-04-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1010	29	course_started	20	2026-04-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1011	29	session	14	2026-05-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1012	29	session	39	2026-04-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1013	29	course_started	94	2026-01-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1014	29	assessment_submitted	119	2026-04-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1015	29	assessment_submitted	112	2026-06-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1016	29	course_started	51	2026-01-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1017	29	assessment_submitted	56	2026-02-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1018	29	session	33	2026-02-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1019	29	lesson_completed	109	2026-01-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1020	29	lesson_completed	54	2025-12-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1021	29	session	48	2026-04-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1022	29	course_started	99	2026-05-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1023	29	course_started	50	2026-03-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1024	29	lesson_completed	24	2026-02-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1025	29	lesson_completed	33	2026-03-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1026	31	assessment_submitted	72	2026-04-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1027	31	session	67	2026-03-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1028	31	lesson_completed	88	2026-06-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1029	31	assessment_submitted	68	2026-05-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1030	31	course_started	63	2026-01-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1031	31	assessment_submitted	104	2025-12-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1032	31	session	26	2026-04-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1033	31	session	26	2026-05-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1034	31	assessment_submitted	66	2026-02-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1035	31	lesson_completed	33	2026-01-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1036	31	course_started	16	2026-05-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1037	31	session	53	2026-01-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1038	31	session	22	2026-04-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1039	31	assessment_submitted	74	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1040	31	assessment_submitted	84	2026-04-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1041	31	lesson_completed	90	2026-04-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1042	31	course_started	80	2026-03-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1043	31	course_started	72	2026-01-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1044	31	session	46	2026-04-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1045	31	lesson_completed	15	2026-01-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1046	31	lesson_completed	51	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1047	31	assessment_submitted	115	2026-04-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1048	31	assessment_submitted	69	2026-05-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1049	31	lesson_completed	68	2025-12-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1050	31	assessment_submitted	100	2026-05-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1051	31	session	101	2025-12-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1052	31	session	69	2026-02-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1053	31	lesson_completed	65	2026-06-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1054	31	lesson_completed	52	2026-05-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1055	31	session	32	2026-05-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1056	31	course_started	78	2026-04-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1057	31	assessment_submitted	107	2026-03-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1058	31	lesson_completed	87	2026-02-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1059	31	course_started	89	2026-02-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1060	31	course_started	51	2026-06-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1061	31	course_started	60	2025-12-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1062	31	lesson_completed	104	2026-05-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1063	31	course_started	74	2025-12-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1064	31	session	43	2025-12-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1065	31	lesson_completed	83	2025-12-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1066	31	session	59	2026-03-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1067	31	course_started	86	2026-05-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1068	31	lesson_completed	61	2026-05-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1069	31	session	74	2026-06-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1070	31	assessment_submitted	73	2025-12-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1071	31	lesson_completed	41	2026-05-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1072	31	course_started	24	2026-03-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1073	31	assessment_submitted	69	2026-01-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1074	31	course_started	101	2026-04-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1075	31	assessment_submitted	45	2026-05-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1076	31	lesson_completed	97	2026-02-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1077	31	lesson_completed	118	2026-02-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1078	31	assessment_submitted	22	2026-04-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1079	31	lesson_completed	117	2026-06-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1080	31	lesson_completed	106	2026-02-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1081	31	assessment_submitted	88	2026-03-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1082	32	assessment_submitted	46	2026-01-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1083	32	lesson_completed	17	2026-05-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1084	32	lesson_completed	115	2025-12-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1085	32	lesson_completed	12	2026-05-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1086	32	session	115	2026-05-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1087	32	course_started	59	2026-03-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1088	32	session	97	2026-05-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1089	32	lesson_completed	78	2026-03-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1090	32	lesson_completed	75	2026-03-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1091	32	lesson_completed	114	2026-03-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1092	32	course_started	34	2026-01-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1093	32	lesson_completed	74	2026-05-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1094	32	assessment_submitted	95	2026-04-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1095	32	assessment_submitted	45	2026-01-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1096	32	course_started	57	2025-12-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1097	32	assessment_submitted	36	2026-04-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1098	32	session	97	2026-03-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1099	32	assessment_submitted	73	2026-05-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1100	32	session	5	2026-04-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1101	32	course_started	73	2026-01-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1102	33	session	51	2026-06-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1103	33	session	27	2026-06-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1104	33	course_started	32	2026-01-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1105	33	lesson_completed	62	2026-02-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1106	33	course_started	63	2025-12-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1107	33	session	63	2026-03-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1108	33	course_started	21	2026-03-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1109	33	lesson_completed	17	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1110	33	lesson_completed	14	2026-03-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1111	33	lesson_completed	21	2026-01-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1112	33	session	30	2025-12-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1113	33	lesson_completed	91	2026-02-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1114	33	lesson_completed	103	2026-01-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1115	33	session	14	2026-05-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1116	33	session	9	2026-03-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1117	33	course_started	104	2025-12-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1118	33	assessment_submitted	35	2026-03-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1119	33	lesson_completed	113	2026-04-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1120	33	lesson_completed	88	2026-01-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1121	33	lesson_completed	27	2026-05-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1122	33	assessment_submitted	109	2026-05-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1123	33	course_started	19	2026-03-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1124	33	session	18	2026-03-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1125	33	lesson_completed	69	2026-05-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1126	33	assessment_submitted	9	2026-04-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1127	33	assessment_submitted	108	2026-04-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1128	33	lesson_completed	46	2026-06-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1129	33	assessment_submitted	82	2026-05-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1130	33	lesson_completed	93	2026-05-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1131	33	course_started	41	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1132	33	course_started	38	2026-05-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1133	33	session	43	2026-03-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1134	33	assessment_submitted	30	2026-05-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1135	33	course_started	54	2026-01-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1136	33	assessment_submitted	94	2026-01-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1137	33	session	6	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1138	33	lesson_completed	49	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1139	33	session	80	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1140	33	assessment_submitted	70	2026-05-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1141	33	course_started	120	2025-12-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1142	34	session	36	2026-04-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1143	34	session	97	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1144	34	lesson_completed	10	2026-01-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1145	34	course_started	30	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1146	34	lesson_completed	69	2026-01-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1147	34	lesson_completed	99	2026-04-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1148	34	lesson_completed	34	2026-01-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1149	34	session	54	2026-01-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1150	34	lesson_completed	36	2026-03-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1151	34	session	111	2026-01-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1152	34	lesson_completed	97	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1153	34	assessment_submitted	94	2025-12-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1154	34	session	49	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1155	34	course_started	77	2026-02-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1156	34	lesson_completed	76	2026-03-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1157	34	course_started	67	2026-04-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1158	34	session	20	2026-01-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1159	34	course_started	63	2026-01-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1160	34	session	105	2026-02-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1161	34	lesson_completed	63	2025-12-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1162	34	assessment_submitted	32	2026-03-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1163	34	assessment_submitted	85	2026-05-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1164	34	session	114	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1165	34	session	38	2026-02-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1166	34	assessment_submitted	37	2026-05-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1167	34	course_started	11	2026-03-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1168	34	course_started	115	2026-03-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1169	34	assessment_submitted	38	2026-03-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1170	34	assessment_submitted	116	2026-05-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1171	34	course_started	69	2026-04-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1172	34	lesson_completed	51	2026-05-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1173	34	lesson_completed	18	2026-02-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1174	34	lesson_completed	116	2026-03-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1175	34	session	66	2026-01-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1176	34	assessment_submitted	79	2026-06-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1177	34	assessment_submitted	79	2026-02-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1178	34	assessment_submitted	79	2026-04-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1179	34	session	28	2025-12-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1180	34	course_started	22	2026-04-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1181	34	course_started	69	2026-06-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1182	34	session	43	2026-04-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1183	34	course_started	49	2026-04-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1184	34	course_started	9	2026-01-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1185	34	assessment_submitted	96	2026-02-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1186	34	assessment_submitted	75	2025-12-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1187	34	session	67	2026-04-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1188	34	assessment_submitted	71	2026-04-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1189	34	session	113	2026-02-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1190	34	course_started	93	2026-03-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1191	34	course_started	73	2026-03-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1192	34	assessment_submitted	26	2026-01-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1193	34	course_started	111	2025-12-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1194	34	session	33	2026-03-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1195	34	course_started	8	2026-03-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1196	34	lesson_completed	45	2026-03-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1197	34	lesson_completed	15	2026-03-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1198	34	lesson_completed	25	2026-06-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1199	34	course_started	82	2026-02-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1200	34	assessment_submitted	16	2026-05-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1201	35	course_started	63	2026-03-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1202	35	course_started	49	2026-01-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1203	35	course_started	75	2025-12-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1204	35	session	59	2026-03-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1205	35	lesson_completed	89	2026-04-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1206	35	assessment_submitted	83	2026-02-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1207	35	course_started	110	2026-02-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1208	35	session	33	2026-01-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1209	35	session	55	2026-02-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1210	35	session	43	2026-03-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1211	35	lesson_completed	67	2026-05-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1212	35	lesson_completed	85	2026-05-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1213	35	lesson_completed	84	2026-06-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1214	35	session	15	2026-04-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1215	35	lesson_completed	74	2026-03-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1216	35	course_started	31	2026-03-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1217	35	session	90	2025-12-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1218	35	session	86	2026-01-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1219	35	lesson_completed	62	2026-03-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1220	35	session	107	2026-06-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1221	35	course_started	113	2026-02-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1222	35	assessment_submitted	116	2026-04-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1223	35	lesson_completed	90	2026-05-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1224	35	lesson_completed	63	2026-02-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1225	35	assessment_submitted	53	2025-12-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1226	35	course_started	44	2026-06-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1227	35	session	107	2025-12-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1228	35	assessment_submitted	29	2026-06-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1229	35	session	94	2026-03-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1230	35	course_started	5	2026-02-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1231	35	assessment_submitted	63	2026-05-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1232	35	lesson_completed	78	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1233	35	assessment_submitted	82	2025-12-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1234	35	session	56	2026-02-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1235	35	assessment_submitted	120	2026-03-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1236	35	assessment_submitted	17	2026-04-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1237	35	course_started	91	2026-02-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1238	35	session	90	2026-05-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1239	35	assessment_submitted	51	2026-01-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1240	35	course_started	79	2026-01-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1241	36	assessment_submitted	64	2026-02-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1242	36	course_started	37	2026-05-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1243	36	course_started	27	2026-04-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1244	36	lesson_completed	82	2025-12-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1245	36	session	52	2026-05-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1246	36	course_started	63	2025-12-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1247	36	session	47	2026-05-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1248	36	lesson_completed	78	2026-02-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1249	36	lesson_completed	88	2026-06-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1250	36	assessment_submitted	112	2025-12-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1251	36	course_started	115	2026-02-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1252	36	session	51	2026-05-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1253	36	session	77	2026-02-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1254	36	session	91	2026-02-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1255	36	session	45	2026-04-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1256	36	course_started	61	2026-05-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1257	36	session	17	2026-06-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1258	36	assessment_submitted	55	2026-04-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1259	36	assessment_submitted	56	2026-01-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1260	36	assessment_submitted	78	2026-02-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1261	36	lesson_completed	98	2026-02-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1262	36	session	40	2026-01-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1263	36	session	26	2026-06-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1264	36	session	44	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1265	36	assessment_submitted	46	2026-01-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1266	37	assessment_submitted	66	2026-03-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1267	37	session	53	2026-03-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1268	37	course_started	72	2026-06-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1269	37	assessment_submitted	106	2025-12-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1270	37	lesson_completed	96	2026-01-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1271	37	lesson_completed	56	2025-12-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1272	37	session	102	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1273	37	course_started	93	2026-03-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1274	37	session	45	2026-06-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1275	37	lesson_completed	68	2026-04-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1276	37	assessment_submitted	119	2026-03-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1277	37	assessment_submitted	9	2025-12-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1278	37	assessment_submitted	86	2026-05-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1279	37	session	18	2026-01-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1280	37	course_started	37	2026-04-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1281	37	session	115	2026-04-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1282	37	assessment_submitted	6	2026-02-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1283	37	session	17	2026-03-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1284	37	course_started	90	2026-05-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1285	37	course_started	85	2026-02-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1286	37	assessment_submitted	106	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1287	37	course_started	32	2026-01-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1288	37	assessment_submitted	23	2026-05-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1289	37	session	84	2026-06-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1290	37	session	48	2026-02-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1291	37	course_started	107	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1292	37	course_started	99	2026-03-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1293	37	session	56	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1294	37	course_started	94	2026-05-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1295	37	course_started	6	2026-04-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1296	37	course_started	110	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1297	37	lesson_completed	89	2025-12-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1298	37	assessment_submitted	51	2026-01-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1299	37	lesson_completed	54	2026-04-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1300	37	course_started	73	2025-12-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1301	37	lesson_completed	76	2026-04-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1302	37	session	27	2025-12-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1303	37	session	20	2026-02-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1304	37	lesson_completed	29	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1305	37	lesson_completed	31	2026-03-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1306	37	course_started	46	2026-04-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1307	37	lesson_completed	100	2025-12-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1308	37	assessment_submitted	22	2026-02-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1309	37	course_started	11	2026-04-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1310	37	lesson_completed	67	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1311	37	course_started	27	2026-05-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1312	37	assessment_submitted	49	2026-06-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1313	37	lesson_completed	29	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1314	37	assessment_submitted	15	2026-03-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1315	37	assessment_submitted	15	2025-12-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1316	37	course_started	109	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1317	38	session	64	2026-03-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1318	38	lesson_completed	26	2025-12-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1319	38	session	38	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1320	38	lesson_completed	100	2026-04-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1321	38	session	102	2026-01-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1322	38	course_started	75	2026-02-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1323	38	lesson_completed	17	2026-03-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1324	38	assessment_submitted	13	2026-02-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1325	38	session	54	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1326	38	course_started	55	2026-01-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1327	38	lesson_completed	12	2026-02-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1328	38	course_started	9	2026-03-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1329	38	session	69	2026-02-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1330	38	session	115	2026-05-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1331	38	session	74	2026-02-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1332	38	lesson_completed	10	2026-04-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1333	38	course_started	11	2026-02-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1334	38	assessment_submitted	14	2026-02-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1335	38	course_started	92	2026-06-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1336	38	lesson_completed	97	2026-04-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1337	38	session	118	2026-01-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1338	38	session	46	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1339	38	course_started	72	2026-05-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1340	38	assessment_submitted	117	2026-03-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1341	38	session	104	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1342	38	session	22	2026-04-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1343	38	assessment_submitted	34	2026-02-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1344	38	session	8	2026-01-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1345	38	assessment_submitted	9	2026-03-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1346	38	assessment_submitted	77	2026-05-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1347	38	lesson_completed	110	2026-04-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1348	38	session	45	2025-12-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1349	38	lesson_completed	100	2026-03-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1350	38	session	18	2026-04-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1351	38	lesson_completed	41	2026-03-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1352	38	lesson_completed	54	2026-02-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1353	38	assessment_submitted	78	2025-12-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1354	38	lesson_completed	87	2026-02-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1355	38	lesson_completed	68	2025-12-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1356	38	assessment_submitted	109	2026-01-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1357	38	lesson_completed	54	2026-03-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1358	38	course_started	35	2026-06-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1359	38	lesson_completed	68	2026-04-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1360	38	lesson_completed	11	2026-02-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1361	39	course_started	91	2026-03-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1362	39	course_started	107	2026-03-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1363	39	assessment_submitted	101	2026-05-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1364	39	assessment_submitted	78	2026-01-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1365	39	session	70	2026-04-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1366	39	session	95	2025-12-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1367	39	lesson_completed	44	2026-03-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1368	39	lesson_completed	10	2026-01-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1369	39	course_started	52	2026-04-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1370	39	session	59	2026-03-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1371	39	course_started	12	2026-02-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1372	39	course_started	87	2026-04-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1373	39	assessment_submitted	33	2026-02-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1374	39	course_started	76	2026-01-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1375	39	course_started	108	2026-03-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1376	39	session	113	2026-01-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1377	39	lesson_completed	23	2026-04-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1378	39	lesson_completed	29	2025-12-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1379	39	lesson_completed	13	2026-03-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1380	39	session	49	2026-05-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1381	39	session	107	2026-05-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1382	39	session	16	2026-05-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1383	39	course_started	68	2025-12-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1384	39	lesson_completed	93	2026-02-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1385	39	lesson_completed	111	2026-02-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1386	39	session	78	2026-01-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1387	39	course_started	68	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1388	39	assessment_submitted	63	2026-02-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1389	39	assessment_submitted	84	2026-06-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1390	39	assessment_submitted	5	2026-01-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1391	39	course_started	62	2026-04-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1392	39	course_started	30	2026-04-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1393	39	assessment_submitted	44	2026-02-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1394	39	assessment_submitted	111	2026-05-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1395	39	session	35	2026-05-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1396	39	course_started	42	2026-04-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1397	39	course_started	53	2026-06-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1398	39	assessment_submitted	57	2026-02-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1399	39	lesson_completed	86	2026-06-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1400	39	session	64	2026-03-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1401	39	assessment_submitted	44	2026-02-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1402	39	lesson_completed	30	2026-05-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1403	39	course_started	45	2026-03-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1404	39	lesson_completed	13	2026-02-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1405	39	course_started	86	2026-03-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1406	39	lesson_completed	12	2026-04-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1407	39	assessment_submitted	42	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1408	39	lesson_completed	106	2026-02-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1409	2	lesson_completed	5	2026-05-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1410	2	assessment_submitted	92	2026-05-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1411	2	assessment_submitted	81	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1412	2	course_started	16	2025-12-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1413	2	course_started	50	2026-01-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1414	2	assessment_submitted	19	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1415	2	course_started	80	2026-01-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1416	2	assessment_submitted	119	2026-05-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1417	2	assessment_submitted	50	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1418	2	course_started	94	2026-03-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1419	2	session	113	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1420	2	course_started	86	2026-05-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1421	2	assessment_submitted	109	2026-02-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1422	2	lesson_completed	68	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1423	2	assessment_submitted	104	2026-02-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1424	2	assessment_submitted	106	2026-02-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1425	2	course_started	101	2026-02-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1426	2	course_started	117	2026-05-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1427	2	lesson_completed	90	2025-12-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1428	2	assessment_submitted	26	2025-12-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1429	2	assessment_submitted	17	2026-04-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1430	2	course_started	22	2026-03-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1431	2	course_started	108	2026-05-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1432	2	lesson_completed	66	2026-04-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1433	2	session	84	2026-04-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1434	2	course_started	12	2025-12-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1435	2	lesson_completed	98	2026-04-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1436	2	lesson_completed	88	2026-02-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1437	2	course_started	81	2026-03-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1438	2	session	68	2025-12-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1439	2	assessment_submitted	60	2026-01-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1440	2	session	14	2025-12-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1441	2	assessment_submitted	58	2026-02-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1442	2	assessment_submitted	33	2026-02-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1443	2	assessment_submitted	10	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1444	2	assessment_submitted	73	2026-03-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1445	2	lesson_completed	94	2026-05-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1446	2	session	112	2026-05-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1447	2	course_started	62	2026-03-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1448	2	session	52	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1449	2	session	44	2026-04-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1450	2	course_started	18	2025-12-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1451	2	assessment_submitted	24	2026-04-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1452	2	assessment_submitted	24	2026-05-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1453	2	assessment_submitted	111	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1454	2	assessment_submitted	31	2026-04-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1455	2	lesson_completed	31	2026-01-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1456	2	assessment_submitted	72	2025-12-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1457	2	lesson_completed	14	2026-04-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1458	9	lesson_completed	87	2026-03-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1459	9	course_started	92	2026-05-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1460	9	lesson_completed	68	2026-02-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1461	9	lesson_completed	119	2026-04-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1462	9	lesson_completed	106	2026-02-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1463	9	assessment_submitted	87	2026-03-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1464	9	course_started	40	2026-05-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1465	9	session	46	2026-05-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1466	9	session	62	2026-05-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1467	9	course_started	5	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1468	9	lesson_completed	27	2025-12-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1469	9	lesson_completed	19	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1470	9	lesson_completed	30	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1471	9	assessment_submitted	93	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1472	9	course_started	100	2026-02-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1473	9	course_started	111	2026-04-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1474	9	session	101	2026-05-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1475	9	assessment_submitted	114	2026-03-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1476	9	course_started	51	2026-05-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1477	9	assessment_submitted	14	2026-05-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1478	9	session	58	2026-04-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1479	9	session	40	2026-01-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1480	9	session	106	2025-12-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1481	9	lesson_completed	74	2026-01-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1482	9	lesson_completed	49	2026-01-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1483	9	assessment_submitted	110	2026-02-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1484	9	session	113	2026-05-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1485	9	session	38	2026-05-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1486	9	assessment_submitted	78	2026-04-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1487	9	course_started	14	2025-12-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1488	9	session	111	2026-03-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1489	9	lesson_completed	97	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1490	9	session	74	2026-06-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1491	9	assessment_submitted	21	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1492	9	assessment_submitted	71	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1493	9	assessment_submitted	44	2026-03-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1494	9	session	91	2025-12-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1495	9	session	26	2026-02-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1496	20	session	54	2025-12-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1497	20	lesson_completed	50	2026-05-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1498	20	course_started	64	2026-05-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1499	20	assessment_submitted	97	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1500	20	session	107	2026-05-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1501	20	course_started	36	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1502	20	course_started	57	2026-03-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1503	20	lesson_completed	109	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1504	20	lesson_completed	32	2025-12-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1505	20	assessment_submitted	8	2026-01-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1506	20	session	15	2026-02-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1507	20	session	14	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1508	20	lesson_completed	67	2026-04-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1509	20	course_started	62	2026-05-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1510	20	lesson_completed	106	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1511	20	assessment_submitted	86	2025-12-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1512	20	lesson_completed	19	2026-02-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1513	20	course_started	65	2026-03-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1514	20	assessment_submitted	56	2026-05-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1515	20	assessment_submitted	15	2025-12-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1516	20	session	70	2026-01-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1517	20	course_started	15	2026-04-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1518	20	course_started	46	2025-12-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1519	20	lesson_completed	83	2026-03-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1520	20	course_started	40	2026-05-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1521	20	session	48	2026-02-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1522	20	course_started	20	2026-03-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1523	20	assessment_submitted	44	2026-02-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1524	20	lesson_completed	15	2026-03-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1525	20	lesson_completed	29	2026-01-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1526	20	assessment_submitted	65	2026-04-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1527	20	assessment_submitted	92	2025-12-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1528	20	course_started	7	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1529	20	lesson_completed	15	2025-12-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1530	20	assessment_submitted	76	2026-04-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1531	20	assessment_submitted	65	2026-05-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1532	20	assessment_submitted	97	2026-01-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1533	30	assessment_submitted	40	2026-06-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1534	30	session	14	2026-05-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1535	30	session	62	2026-05-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1536	30	lesson_completed	94	2026-05-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1537	30	assessment_submitted	15	2026-01-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1538	30	lesson_completed	80	2026-04-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1539	30	course_started	102	2026-05-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1540	30	lesson_completed	85	2026-01-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1541	30	session	88	2026-03-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1542	30	course_started	78	2026-04-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1543	30	assessment_submitted	63	2026-01-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1544	30	assessment_submitted	7	2026-03-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1545	30	assessment_submitted	48	2026-05-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1546	30	assessment_submitted	58	2025-12-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1547	30	assessment_submitted	98	2026-01-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1548	30	session	98	2026-05-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1549	30	course_started	51	2026-02-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1550	30	session	53	2026-01-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1551	30	session	100	2025-12-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1552	30	course_started	69	2026-04-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1553	30	session	18	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1554	30	lesson_completed	93	2026-01-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1555	30	lesson_completed	116	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1556	30	assessment_submitted	37	2026-01-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1557	30	course_started	97	2026-01-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1558	30	assessment_submitted	110	2026-02-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1559	30	assessment_submitted	98	2026-04-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1560	30	lesson_completed	21	2026-04-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1561	30	session	118	2025-12-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1562	30	session	26	2026-05-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1563	30	assessment_submitted	97	2026-04-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1564	30	assessment_submitted	83	2026-05-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1565	30	session	79	2026-05-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1566	30	lesson_completed	36	2026-03-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1567	30	assessment_submitted	67	2026-03-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1568	30	course_started	109	2026-06-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1569	30	assessment_submitted	53	2026-03-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1570	30	course_started	47	2026-04-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1571	30	session	91	2026-03-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1572	40	lesson_completed	94	2025-12-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1573	40	lesson_completed	16	2026-04-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1574	40	session	6	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1575	40	assessment_submitted	43	2025-12-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1576	40	course_started	119	2025-12-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1577	40	session	13	2026-06-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1578	40	course_started	77	2026-01-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1579	40	session	97	2026-05-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1580	40	lesson_completed	114	2026-01-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1581	40	lesson_completed	106	2025-12-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1582	40	lesson_completed	46	2026-05-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1583	40	session	27	2026-02-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1584	40	lesson_completed	69	2026-04-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1585	40	lesson_completed	89	2026-03-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1586	40	lesson_completed	26	2026-04-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1587	40	course_started	71	2026-05-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1588	40	session	51	2026-05-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1589	40	lesson_completed	102	2026-01-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1590	40	assessment_submitted	113	2026-05-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1591	40	course_started	41	2026-03-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1592	40	lesson_completed	63	2025-12-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1593	40	course_started	108	2025-12-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1594	40	lesson_completed	50	2026-04-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1595	40	course_started	42	2026-02-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1596	40	course_started	5	2026-06-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1597	40	course_started	18	2026-01-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1598	40	course_started	117	2026-06-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1599	40	assessment_submitted	99	2025-12-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1600	40	lesson_completed	32	2025-12-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1601	40	course_started	100	2025-12-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1602	40	session	78	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1603	40	lesson_completed	114	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1604	40	assessment_submitted	36	2026-01-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1605	40	assessment_submitted	105	2026-02-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1606	40	course_started	57	2026-05-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1607	40	course_started	60	2026-06-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1608	40	assessment_submitted	15	2026-05-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1609	40	course_started	66	2026-03-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1610	40	lesson_completed	60	2026-06-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1611	40	session	35	2026-04-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1612	40	assessment_submitted	56	2025-12-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1613	40	course_started	15	2026-03-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1614	40	course_started	19	2026-03-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1615	40	session	115	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1616	40	course_started	59	2026-05-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1617	40	course_started	107	2026-05-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1618	40	course_started	88	2026-02-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1619	40	lesson_completed	102	2026-02-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1620	40	assessment_submitted	25	2026-01-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1621	40	assessment_submitted	57	2026-05-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1622	40	lesson_completed	118	2026-01-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1623	40	assessment_submitted	107	2026-02-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1624	40	session	5	2025-12-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1625	40	assessment_submitted	77	2026-05-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1626	40	assessment_submitted	12	2026-03-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1627	40	session	39	2026-01-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1628	40	session	46	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1629	40	session	61	2026-01-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1630	40	assessment_submitted	101	2026-02-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1631	40	session	18	2026-04-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1632	41	session	55	2026-05-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1633	41	assessment_submitted	49	2025-12-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1634	41	lesson_completed	9	2026-01-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1635	41	session	118	2026-05-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1636	41	course_started	24	2026-06-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1637	41	session	34	2026-04-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1638	41	assessment_submitted	37	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1639	41	course_started	90	2026-06-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1640	41	session	79	2026-06-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1641	41	session	29	2026-04-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1642	41	assessment_submitted	32	2026-01-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1643	41	session	47	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1644	41	lesson_completed	76	2026-04-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1645	41	course_started	37	2026-03-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1646	41	session	29	2026-04-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1647	41	lesson_completed	20	2026-01-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1648	41	session	77	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1649	41	lesson_completed	66	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1650	41	lesson_completed	27	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1651	41	course_started	106	2026-05-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1652	41	assessment_submitted	98	2026-05-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1653	41	course_started	89	2026-01-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1654	41	course_started	112	2026-04-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1655	41	course_started	5	2026-03-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1656	41	lesson_completed	72	2026-03-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1657	41	course_started	39	2026-03-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1658	41	course_started	15	2026-03-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1659	42	lesson_completed	119	2026-04-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1660	42	session	90	2026-04-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1661	42	course_started	5	2026-04-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1662	42	lesson_completed	5	2026-05-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1663	42	course_started	81	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1664	42	lesson_completed	32	2026-01-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1665	42	assessment_submitted	12	2026-06-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1666	42	assessment_submitted	19	2026-05-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1667	42	lesson_completed	104	2025-12-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1668	42	session	88	2026-05-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1669	42	course_started	66	2026-03-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1670	42	assessment_submitted	6	2026-03-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1671	42	lesson_completed	113	2026-04-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1672	42	lesson_completed	101	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1673	42	lesson_completed	119	2026-04-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1674	42	session	23	2026-04-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1675	42	lesson_completed	36	2026-02-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1676	42	session	71	2026-02-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1677	42	course_started	43	2026-03-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1678	42	lesson_completed	101	2026-05-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1679	42	session	120	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1680	42	course_started	12	2026-05-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1681	42	course_started	46	2025-12-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1682	42	session	83	2025-12-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1683	42	lesson_completed	60	2026-02-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1684	42	assessment_submitted	76	2026-01-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1685	42	session	102	2026-02-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1686	42	assessment_submitted	79	2026-06-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1687	42	session	36	2026-05-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1688	42	assessment_submitted	42	2025-12-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1689	42	session	72	2026-03-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1690	42	assessment_submitted	101	2026-01-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1691	42	session	94	2026-04-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1692	42	session	113	2026-01-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1693	42	lesson_completed	115	2026-03-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1694	42	lesson_completed	105	2026-03-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1695	42	session	117	2026-05-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1696	42	lesson_completed	79	2026-03-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1697	42	lesson_completed	102	2026-03-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1698	42	course_started	65	2026-05-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1699	42	lesson_completed	40	2026-05-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1700	42	course_started	72	2026-02-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1701	42	lesson_completed	97	2026-05-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1702	42	assessment_submitted	79	2026-05-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1703	42	assessment_submitted	67	2026-05-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1704	42	assessment_submitted	49	2026-03-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1705	42	lesson_completed	61	2026-05-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1706	42	course_started	113	2026-02-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1707	42	session	120	2026-02-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1708	42	lesson_completed	48	2025-12-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1709	42	course_started	61	2026-05-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1710	42	course_started	99	2026-02-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1711	42	session	67	2026-04-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1712	43	lesson_completed	32	2026-01-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1713	43	lesson_completed	17	2026-03-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1714	43	lesson_completed	85	2026-01-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1715	43	lesson_completed	63	2026-04-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1716	43	lesson_completed	9	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1717	43	assessment_submitted	120	2026-01-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1718	43	course_started	44	2026-05-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1719	43	session	33	2026-01-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1720	43	lesson_completed	14	2026-01-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1721	43	lesson_completed	10	2026-02-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1722	43	course_started	21	2026-05-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1723	43	course_started	118	2026-05-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1724	43	assessment_submitted	25	2026-01-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1725	43	session	88	2026-01-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1726	43	lesson_completed	37	2025-12-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1727	43	assessment_submitted	20	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1728	43	assessment_submitted	108	2026-01-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1729	43	session	31	2026-03-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1730	43	assessment_submitted	73	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1731	43	session	40	2026-01-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1732	43	course_started	70	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1733	43	course_started	40	2026-04-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1734	43	assessment_submitted	54	2025-12-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1735	43	lesson_completed	110	2026-04-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1736	44	assessment_submitted	37	2026-05-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1737	44	session	45	2026-05-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1738	44	session	79	2026-01-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1739	44	session	12	2026-02-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1740	44	assessment_submitted	97	2026-06-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1741	44	course_started	97	2026-04-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1742	44	assessment_submitted	81	2026-03-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1743	44	session	32	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1744	44	assessment_submitted	71	2026-01-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1745	44	lesson_completed	42	2026-06-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1746	44	course_started	81	2026-01-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1747	44	course_started	113	2026-06-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1748	44	lesson_completed	92	2026-03-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1749	44	session	96	2026-03-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1750	44	assessment_submitted	99	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1751	44	assessment_submitted	29	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1752	44	lesson_completed	10	2026-03-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1753	44	course_started	114	2026-01-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1754	44	session	21	2025-12-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1755	44	course_started	80	2025-12-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1756	44	lesson_completed	59	2026-04-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1757	45	lesson_completed	108	2026-02-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1758	45	session	17	2026-03-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1759	45	assessment_submitted	53	2026-01-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1760	45	lesson_completed	41	2025-12-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1761	45	lesson_completed	20	2025-12-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1762	45	course_started	76	2026-01-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1763	45	assessment_submitted	77	2026-05-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1764	45	course_started	34	2026-03-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1765	45	lesson_completed	32	2026-03-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1766	45	course_started	120	2025-12-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1767	45	session	80	2026-01-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1768	45	lesson_completed	105	2025-12-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1769	45	course_started	6	2026-03-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1770	45	course_started	99	2026-02-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1771	45	course_started	5	2026-04-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1772	45	assessment_submitted	40	2025-12-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1773	45	course_started	45	2026-04-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1774	45	assessment_submitted	19	2026-05-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1775	45	course_started	88	2025-12-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1776	45	assessment_submitted	68	2026-02-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1777	45	session	30	2026-02-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1778	45	lesson_completed	37	2026-04-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1779	45	session	26	2025-12-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1780	45	course_started	35	2026-04-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1781	45	assessment_submitted	100	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1782	45	assessment_submitted	72	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1783	45	session	22	2026-05-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1784	45	session	70	2026-05-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1785	45	session	32	2026-03-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1786	45	assessment_submitted	117	2026-06-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1787	45	assessment_submitted	115	2026-04-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1788	45	assessment_submitted	32	2026-01-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1789	45	session	87	2025-12-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1790	45	course_started	45	2026-02-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1791	45	session	28	2026-03-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1792	45	session	112	2025-12-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1793	45	lesson_completed	69	2026-04-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1794	45	course_started	13	2026-02-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1795	46	lesson_completed	6	2026-05-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1796	46	assessment_submitted	55	2026-04-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1797	46	session	114	2026-03-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1798	46	lesson_completed	37	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1799	46	session	97	2026-05-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1800	46	course_started	19	2026-02-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1801	46	course_started	83	2026-03-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1802	46	course_started	10	2026-01-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1803	46	assessment_submitted	69	2026-01-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1804	46	session	71	2026-03-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1805	46	session	108	2026-02-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1806	46	lesson_completed	30	2026-05-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1807	46	course_started	38	2026-05-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1808	46	assessment_submitted	91	2026-04-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1809	46	session	38	2026-05-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1810	46	assessment_submitted	105	2026-05-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1811	46	course_started	49	2026-06-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1812	46	course_started	84	2026-01-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1813	46	lesson_completed	49	2026-02-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1814	46	course_started	92	2025-12-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1815	46	session	81	2026-03-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1816	46	assessment_submitted	76	2026-01-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1817	46	assessment_submitted	45	2026-05-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1818	46	lesson_completed	73	2026-04-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1819	46	assessment_submitted	99	2026-03-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1820	46	lesson_completed	47	2026-02-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1821	46	assessment_submitted	72	2025-12-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1822	46	lesson_completed	117	2026-04-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1823	46	lesson_completed	68	2026-06-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1824	46	lesson_completed	63	2026-01-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1825	46	assessment_submitted	53	2026-04-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1826	46	session	30	2026-02-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1827	46	lesson_completed	16	2026-05-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1828	46	assessment_submitted	21	2025-12-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1829	46	session	21	2026-05-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1830	46	course_started	16	2026-02-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1831	46	assessment_submitted	59	2026-02-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1832	46	course_started	100	2026-05-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1833	46	session	16	2026-04-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1834	46	lesson_completed	52	2026-02-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1835	46	course_started	86	2025-12-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1836	46	session	76	2026-04-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1837	46	assessment_submitted	14	2026-01-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1838	46	session	39	2026-01-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1839	46	assessment_submitted	24	2026-04-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1840	46	lesson_completed	45	2026-03-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1841	46	assessment_submitted	7	2026-05-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1842	46	course_started	46	2026-03-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1843	46	lesson_completed	86	2026-03-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1844	46	assessment_submitted	101	2025-12-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1845	46	lesson_completed	60	2026-04-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1846	47	lesson_completed	46	2026-01-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1847	47	assessment_submitted	51	2025-12-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1848	47	course_started	46	2026-03-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1849	47	session	36	2026-05-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1850	47	session	76	2025-12-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1851	47	session	55	2026-04-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1852	47	lesson_completed	57	2025-12-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1853	47	course_started	58	2026-04-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1854	47	lesson_completed	117	2026-04-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1855	47	lesson_completed	25	2026-04-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1856	47	session	7	2026-03-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1857	47	course_started	35	2026-03-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1858	47	course_started	90	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1859	47	lesson_completed	8	2026-05-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1860	47	course_started	102	2026-02-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1861	47	lesson_completed	26	2025-12-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1862	47	lesson_completed	83	2026-05-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1863	47	course_started	5	2026-05-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1864	47	lesson_completed	93	2026-04-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1865	47	lesson_completed	50	2026-03-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1866	47	session	47	2026-06-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1867	47	course_started	61	2026-02-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1868	47	session	6	2026-06-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1869	47	course_started	29	2026-01-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1870	47	assessment_submitted	32	2026-05-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1871	47	lesson_completed	14	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1872	47	lesson_completed	73	2026-02-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1873	47	assessment_submitted	107	2025-12-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1874	47	course_started	92	2026-05-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1875	47	lesson_completed	105	2026-06-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1876	47	assessment_submitted	9	2026-03-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1877	47	lesson_completed	66	2026-04-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1878	47	session	22	2026-01-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1879	47	lesson_completed	25	2026-04-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1880	47	lesson_completed	49	2026-03-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1881	48	session	72	2026-01-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1882	48	lesson_completed	90	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1883	48	lesson_completed	54	2025-12-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1884	48	course_started	47	2026-05-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1885	48	session	37	2026-03-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1886	48	assessment_submitted	72	2026-03-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1887	48	course_started	14	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1888	48	lesson_completed	29	2026-05-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1889	48	session	59	2026-01-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1890	48	lesson_completed	21	2026-03-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1891	48	lesson_completed	15	2026-04-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1892	48	session	63	2026-01-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1893	48	lesson_completed	109	2026-03-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1894	48	course_started	53	2026-03-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1895	48	course_started	88	2025-12-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1896	48	session	99	2026-05-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1897	48	session	120	2026-04-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1898	48	session	36	2026-02-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1899	48	assessment_submitted	111	2026-03-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1900	48	lesson_completed	93	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1901	48	session	60	2026-05-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1902	48	session	92	2026-03-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1903	48	course_started	104	2026-02-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1904	48	assessment_submitted	58	2026-03-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1905	48	assessment_submitted	88	2026-05-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1906	48	course_started	59	2026-01-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1907	48	session	28	2026-02-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1908	48	course_started	33	2026-01-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1909	48	course_started	119	2026-05-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1910	48	assessment_submitted	69	2025-12-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1911	48	course_started	58	2026-05-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1912	48	lesson_completed	91	2026-01-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1913	48	lesson_completed	46	2026-01-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1914	48	course_started	51	2026-02-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1915	48	session	74	2026-03-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1916	48	assessment_submitted	85	2025-12-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1917	48	assessment_submitted	98	2026-06-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1918	48	course_started	116	2026-03-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1919	48	assessment_submitted	68	2026-01-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1920	48	session	53	2025-12-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1921	48	lesson_completed	54	2026-04-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1922	49	session	14	2026-04-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1923	49	lesson_completed	8	2026-01-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1924	49	course_started	76	2026-04-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1925	49	lesson_completed	42	2025-12-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1926	49	course_started	83	2026-04-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1927	49	assessment_submitted	9	2025-12-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1928	49	course_started	63	2026-01-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1929	49	session	51	2026-03-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1930	49	assessment_submitted	110	2026-05-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1931	49	lesson_completed	64	2026-06-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1932	49	course_started	105	2026-01-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1933	49	session	8	2026-02-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1934	49	course_started	37	2026-02-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1935	49	assessment_submitted	74	2026-05-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1936	49	assessment_submitted	116	2026-02-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1937	49	session	73	2026-01-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1938	49	course_started	48	2026-01-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1939	49	assessment_submitted	34	2026-02-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1940	49	session	23	2026-02-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1941	49	course_started	91	2026-03-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1942	49	lesson_completed	55	2026-02-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1943	49	lesson_completed	83	2026-03-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1944	49	course_started	109	2026-04-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1945	49	session	115	2025-12-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1946	49	assessment_submitted	44	2026-04-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1947	49	course_started	108	2026-02-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1948	49	course_started	99	2026-01-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1949	49	assessment_submitted	105	2026-03-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1950	49	lesson_completed	81	2026-04-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1951	49	course_started	106	2026-01-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1952	49	lesson_completed	119	2026-05-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1953	49	course_started	47	2026-03-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1954	49	course_started	43	2026-01-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1955	49	session	51	2025-12-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1956	49	assessment_submitted	105	2026-06-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1957	49	assessment_submitted	9	2026-03-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1958	49	session	26	2026-01-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1959	49	session	71	2026-05-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1960	49	assessment_submitted	48	2025-12-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1961	49	session	90	2025-12-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1962	49	assessment_submitted	49	2026-04-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1963	49	course_started	83	2026-04-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1964	49	assessment_submitted	6	2026-01-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1965	49	assessment_submitted	10	2026-02-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1966	49	lesson_completed	91	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1967	49	course_started	71	2026-02-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1968	49	session	108	2026-02-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1969	49	assessment_submitted	8	2026-01-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1970	49	course_started	58	2026-05-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1971	49	course_started	39	2026-01-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1972	49	assessment_submitted	59	2026-01-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1973	49	session	7	2026-05-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1974	49	session	10	2026-04-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1975	49	session	10	2026-05-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1976	49	lesson_completed	54	2026-05-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1977	50	course_started	80	2026-04-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1978	50	session	78	2026-05-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1979	50	course_started	102	2026-02-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1980	50	lesson_completed	47	2026-04-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1981	50	assessment_submitted	63	2026-01-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1982	50	session	11	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1983	50	assessment_submitted	51	2026-03-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1984	50	course_started	25	2026-01-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1985	50	course_started	9	2026-03-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1986	50	session	107	2026-05-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1987	50	course_started	71	2026-06-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1988	50	lesson_completed	62	2026-03-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1989	50	session	63	2026-05-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1990	50	lesson_completed	35	2026-02-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1991	50	course_started	41	2026-01-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1992	50	lesson_completed	30	2026-04-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1993	50	session	58	2026-04-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1994	50	lesson_completed	89	2026-04-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1995	50	session	44	2026-02-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1996	50	session	95	2026-03-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1997	50	assessment_submitted	101	2026-04-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1998	50	session	111	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
1999	50	session	29	2026-02-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2000	50	session	75	2026-04-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2001	50	assessment_submitted	22	2026-05-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2002	50	session	89	2026-03-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2003	50	assessment_submitted	116	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2004	50	course_started	110	2026-01-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2005	50	assessment_submitted	49	2026-05-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2006	50	session	47	2025-12-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2007	50	assessment_submitted	36	2026-03-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2008	50	lesson_completed	69	2026-02-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2009	50	session	108	2026-03-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2010	50	course_started	32	2026-02-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2011	50	session	8	2026-01-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2012	50	assessment_submitted	63	2026-03-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2013	50	lesson_completed	28	2026-05-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2014	50	session	60	2026-05-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2015	50	course_started	88	2026-02-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2016	50	session	62	2026-03-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2017	50	lesson_completed	32	2026-04-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2018	50	session	46	2026-05-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2019	50	assessment_submitted	49	2026-02-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2020	50	lesson_completed	14	2026-03-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2021	50	course_started	43	2026-05-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2022	50	lesson_completed	73	2026-01-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2023	51	assessment_submitted	81	2026-03-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2024	51	course_started	66	2026-01-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2025	51	lesson_completed	78	2025-12-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2026	51	assessment_submitted	68	2026-05-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2027	51	assessment_submitted	36	2026-03-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2028	51	course_started	108	2026-01-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2029	51	lesson_completed	56	2026-03-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2030	51	session	92	2026-03-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2031	51	session	56	2026-02-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2032	51	assessment_submitted	65	2026-06-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2033	51	session	16	2025-12-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2034	51	session	99	2026-01-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2035	51	assessment_submitted	69	2025-12-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2036	51	assessment_submitted	27	2026-02-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2037	51	lesson_completed	10	2026-05-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2038	51	course_started	116	2026-04-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2039	51	course_started	44	2026-04-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2040	51	lesson_completed	108	2026-02-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2041	51	course_started	68	2025-12-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2042	51	lesson_completed	108	2026-01-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2043	51	assessment_submitted	48	2026-01-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2044	51	lesson_completed	5	2026-05-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2045	51	course_started	86	2025-12-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2046	51	assessment_submitted	39	2026-05-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2047	51	lesson_completed	97	2026-03-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2048	51	lesson_completed	100	2026-01-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2049	51	lesson_completed	24	2026-04-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2050	51	course_started	58	2025-12-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2051	51	session	98	2026-01-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2052	51	session	74	2025-12-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2053	51	session	62	2026-01-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2054	51	lesson_completed	104	2026-06-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2055	51	course_started	77	2025-12-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2056	51	assessment_submitted	83	2026-04-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2057	51	session	83	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2058	51	session	109	2026-01-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2059	51	course_started	86	2026-06-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2060	51	assessment_submitted	40	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2061	51	lesson_completed	33	2026-03-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2062	51	assessment_submitted	51	2026-02-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2063	51	assessment_submitted	53	2026-04-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2064	51	course_started	64	2026-01-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2065	52	lesson_completed	39	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2066	52	session	56	2026-05-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2067	52	assessment_submitted	89	2026-03-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2068	52	session	113	2026-01-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2069	52	course_started	22	2026-01-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2070	52	assessment_submitted	64	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2071	52	session	73	2026-01-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2072	52	lesson_completed	27	2026-01-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2073	52	session	59	2026-02-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2074	52	lesson_completed	95	2026-02-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2075	52	course_started	74	2026-02-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2076	52	assessment_submitted	53	2026-02-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2077	52	session	58	2026-05-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2078	52	lesson_completed	74	2026-04-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2079	52	session	22	2026-01-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2080	52	session	43	2026-03-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2081	52	lesson_completed	116	2026-02-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2082	52	course_started	5	2026-03-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2083	52	session	54	2026-01-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2084	52	session	42	2026-04-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2085	52	assessment_submitted	80	2026-01-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2086	52	course_started	103	2026-05-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2087	52	course_started	117	2025-12-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2088	52	lesson_completed	85	2026-03-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2089	52	assessment_submitted	53	2026-01-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2090	52	lesson_completed	65	2026-06-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2091	52	session	81	2026-04-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2092	52	course_started	111	2026-02-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2093	52	lesson_completed	89	2025-12-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2094	52	assessment_submitted	72	2026-03-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2095	52	lesson_completed	109	2026-01-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2096	52	course_started	18	2026-05-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2097	52	lesson_completed	52	2026-05-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2098	52	assessment_submitted	59	2026-03-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2099	52	lesson_completed	6	2026-03-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2100	52	lesson_completed	47	2026-03-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2101	52	lesson_completed	26	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2102	52	lesson_completed	113	2025-12-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2103	52	session	59	2026-04-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2104	52	session	111	2026-01-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2105	52	session	102	2026-03-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2106	52	lesson_completed	8	2026-04-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2107	52	lesson_completed	91	2026-04-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2108	52	assessment_submitted	95	2026-02-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2109	52	assessment_submitted	46	2025-12-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2110	52	lesson_completed	108	2026-05-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2111	52	lesson_completed	112	2026-06-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2112	52	course_started	29	2026-01-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2113	52	assessment_submitted	108	2026-01-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2114	52	session	77	2026-03-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2115	52	course_started	97	2026-04-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2116	52	assessment_submitted	19	2026-04-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2117	52	session	97	2026-05-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2118	52	lesson_completed	36	2026-02-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2119	52	lesson_completed	96	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2120	52	assessment_submitted	77	2025-12-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2121	53	session	25	2025-12-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2122	53	lesson_completed	62	2026-02-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2123	53	lesson_completed	75	2026-04-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2124	53	session	15	2026-01-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2125	53	course_started	52	2026-01-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2126	53	lesson_completed	14	2026-05-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2127	53	course_started	102	2026-03-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2128	53	course_started	119	2026-05-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2129	53	session	28	2026-03-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2130	53	assessment_submitted	54	2026-05-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2131	53	course_started	13	2026-01-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2132	53	session	25	2026-05-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2133	53	lesson_completed	103	2026-01-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2134	53	lesson_completed	62	2025-12-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2135	53	assessment_submitted	108	2026-03-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2136	53	session	15	2026-06-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2137	53	course_started	41	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2138	53	session	42	2026-03-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2139	53	assessment_submitted	77	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2140	53	lesson_completed	65	2026-04-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2141	53	lesson_completed	66	2026-05-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2142	53	assessment_submitted	5	2026-01-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2143	53	session	85	2026-02-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2144	53	session	109	2025-12-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2145	53	assessment_submitted	16	2026-03-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2146	53	session	27	2026-06-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2147	53	lesson_completed	43	2026-04-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2148	53	assessment_submitted	67	2026-01-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2149	53	session	38	2026-02-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2150	53	assessment_submitted	92	2026-01-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2151	53	assessment_submitted	33	2026-01-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2152	53	session	83	2026-05-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2153	53	course_started	94	2026-05-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2154	54	session	70	2026-04-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2155	54	session	71	2026-02-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2156	54	course_started	19	2025-12-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2157	54	assessment_submitted	118	2026-02-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2158	54	assessment_submitted	13	2026-04-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2159	54	assessment_submitted	37	2026-03-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2160	54	assessment_submitted	108	2026-04-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2161	54	course_started	84	2025-12-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2162	54	session	76	2026-04-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2163	54	assessment_submitted	97	2026-04-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2164	54	course_started	13	2026-05-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2165	54	session	80	2026-01-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2166	54	lesson_completed	112	2026-02-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2167	54	assessment_submitted	16	2026-02-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2168	54	session	51	2026-05-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2169	54	lesson_completed	103	2026-04-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2170	54	session	75	2026-04-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2171	54	session	103	2025-12-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2172	54	assessment_submitted	70	2026-04-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2173	54	session	53	2026-01-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2174	54	session	45	2026-01-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2175	54	session	11	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2176	54	course_started	37	2026-03-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2177	54	lesson_completed	22	2026-06-02 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2178	54	session	67	2026-04-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2179	54	course_started	61	2026-05-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2180	54	lesson_completed	74	2026-05-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2181	54	session	75	2026-01-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2182	54	lesson_completed	36	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2183	54	session	6	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2184	54	lesson_completed	108	2026-06-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2185	54	assessment_submitted	74	2026-05-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2186	54	course_started	55	2026-05-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2187	54	assessment_submitted	104	2026-03-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2188	54	assessment_submitted	16	2026-05-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2189	54	course_started	78	2026-04-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2190	54	course_started	90	2026-04-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2191	54	assessment_submitted	49	2026-04-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2192	54	course_started	71	2026-03-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2193	54	course_started	46	2025-12-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2194	54	assessment_submitted	34	2026-02-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2195	54	session	46	2026-01-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2196	54	lesson_completed	54	2025-12-26 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2197	54	course_started	22	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2198	54	course_started	108	2026-03-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2199	54	session	8	2026-05-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2200	54	assessment_submitted	74	2026-02-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2201	54	session	63	2026-05-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2202	54	session	88	2026-03-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2203	54	lesson_completed	103	2026-03-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2204	54	lesson_completed	5	2026-03-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2205	55	session	42	2025-12-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2206	55	session	112	2026-01-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2207	55	lesson_completed	66	2025-12-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2208	55	session	90	2026-05-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2209	55	lesson_completed	70	2026-01-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2210	55	course_started	83	2026-04-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2211	55	session	52	2026-06-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2212	55	assessment_submitted	74	2026-05-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2213	55	lesson_completed	67	2026-05-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2214	55	session	116	2025-12-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2215	55	lesson_completed	46	2026-01-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2216	55	assessment_submitted	80	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2217	55	session	18	2026-03-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2218	55	course_started	93	2026-01-19 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2219	55	session	118	2026-02-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2220	55	session	30	2026-03-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2221	55	course_started	66	2026-02-22 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2222	55	lesson_completed	109	2026-04-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2223	55	lesson_completed	31	2026-02-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2224	55	assessment_submitted	119	2026-03-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2225	55	session	5	2026-04-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2226	55	lesson_completed	83	2026-02-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2227	55	session	120	2026-04-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2228	55	assessment_submitted	62	2026-05-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2229	55	assessment_submitted	77	2026-02-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2230	55	session	46	2026-04-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2231	55	lesson_completed	11	2026-01-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2232	55	course_started	112	2026-04-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2233	55	course_started	30	2026-01-01 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2234	55	course_started	58	2026-06-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2235	55	assessment_submitted	13	2026-02-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2236	55	assessment_submitted	91	2026-03-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2237	55	session	81	2026-03-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2238	55	lesson_completed	110	2026-04-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2239	55	assessment_submitted	64	2026-06-08 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2240	55	lesson_completed	86	2026-02-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2241	55	course_started	39	2026-02-14 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2242	55	session	71	2026-04-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2243	55	lesson_completed	9	2026-04-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2244	55	course_started	66	2026-03-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2245	55	lesson_completed	39	2026-01-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2246	55	lesson_completed	107	2026-02-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2247	55	course_started	45	2026-06-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2248	55	lesson_completed	12	2026-03-24 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2249	55	lesson_completed	115	2026-03-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2250	55	lesson_completed	114	2026-04-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2251	55	assessment_submitted	33	2026-02-11 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2252	55	course_started	88	2026-01-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2253	55	assessment_submitted	23	2026-04-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2254	55	assessment_submitted	24	2026-01-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2255	55	course_started	61	2026-03-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2256	55	session	63	2026-04-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2257	55	lesson_completed	42	2026-02-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2258	55	lesson_completed	19	2026-04-27 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2259	56	course_started	59	2026-01-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2260	56	session	48	2026-05-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2261	56	session	70	2026-05-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2262	56	lesson_completed	21	2025-12-16 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2263	56	session	115	2026-01-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2264	56	assessment_submitted	114	2026-01-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2265	56	course_started	14	2026-01-03 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2266	56	session	61	2026-04-21 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2267	56	course_started	40	2026-04-10 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2268	56	course_started	87	2026-01-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2269	56	course_started	10	2026-01-31 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2270	56	session	7	2025-12-29 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2271	56	course_started	88	2026-04-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2272	56	course_started	111	2026-04-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2273	56	assessment_submitted	52	2026-03-06 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2274	56	assessment_submitted	34	2026-02-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2275	56	course_started	31	2026-05-05 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2276	56	assessment_submitted	72	2026-05-13 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2277	56	assessment_submitted	58	2026-05-28 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2278	56	session	73	2026-04-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2279	56	assessment_submitted	12	2026-01-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2280	56	lesson_completed	20	2026-01-07 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2281	56	assessment_submitted	44	2026-03-18 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2282	56	assessment_submitted	97	2026-05-15 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2283	56	assessment_submitted	75	2026-03-30 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2284	56	assessment_submitted	87	2026-02-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2285	56	course_started	119	2026-04-04 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2286	56	lesson_completed	33	2025-12-25 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2287	56	lesson_completed	88	2026-02-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2288	56	assessment_submitted	42	2026-05-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2289	56	session	118	2026-02-12 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2290	57	lesson_completed	30	2026-04-17 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2291	57	session	5	2026-02-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2292	57	lesson_completed	22	2026-03-23 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2293	57	course_started	58	2026-01-09 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2294	57	session	73	2026-05-20 14:10:30	2026-06-11 14:10:30	2026-06-11 14:10:30
2295	57	session	49	2025-12-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2296	57	session	46	2026-05-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2297	57	assessment_submitted	18	2026-02-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2298	57	course_started	77	2026-03-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2299	57	lesson_completed	72	2026-05-31 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2300	57	course_started	100	2026-02-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2301	57	lesson_completed	13	2026-05-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2302	57	course_started	115	2026-03-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2303	57	lesson_completed	98	2026-03-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2304	57	lesson_completed	111	2026-03-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2305	57	course_started	37	2026-03-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2306	57	assessment_submitted	17	2025-12-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2307	57	lesson_completed	18	2026-01-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2308	57	course_started	109	2025-12-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2309	57	session	21	2026-01-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2310	57	session	78	2026-04-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2311	57	session	59	2026-01-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2312	57	course_started	61	2026-01-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2313	57	session	36	2026-01-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2314	57	assessment_submitted	8	2026-02-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2315	57	session	103	2026-05-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2316	57	lesson_completed	28	2026-03-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2317	57	course_started	81	2026-01-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2318	57	session	67	2026-03-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2319	57	session	5	2026-04-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2320	57	course_started	49	2025-12-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2321	57	course_started	28	2026-04-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2322	57	course_started	70	2026-02-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2323	57	lesson_completed	78	2026-02-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2324	57	session	96	2026-05-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2325	57	assessment_submitted	36	2026-04-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2326	57	session	27	2026-05-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2327	57	course_started	98	2026-01-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2328	57	course_started	7	2025-12-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2329	58	lesson_completed	105	2026-01-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2330	58	course_started	93	2026-03-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2331	58	course_started	30	2025-12-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2332	58	course_started	108	2026-04-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2333	58	session	83	2026-03-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2334	58	assessment_submitted	14	2026-05-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2335	58	assessment_submitted	111	2026-03-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2336	58	lesson_completed	51	2026-06-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2337	58	lesson_completed	109	2026-01-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2338	58	course_started	31	2026-05-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2339	58	session	114	2026-01-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2340	58	session	38	2026-03-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2341	58	session	94	2025-12-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2342	58	session	96	2026-03-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2343	58	course_started	45	2026-02-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2344	58	lesson_completed	8	2026-06-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2345	58	lesson_completed	29	2026-02-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2346	58	lesson_completed	52	2026-02-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2347	58	lesson_completed	120	2026-02-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2348	58	assessment_submitted	52	2025-12-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2349	58	assessment_submitted	41	2025-12-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2350	58	lesson_completed	41	2026-02-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2351	58	assessment_submitted	96	2026-03-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2352	58	lesson_completed	99	2026-04-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2353	58	session	33	2026-04-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2354	59	assessment_submitted	47	2026-01-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2355	59	course_started	9	2026-05-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2356	59	session	5	2026-05-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2357	59	course_started	38	2026-05-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2358	59	course_started	36	2026-02-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2359	59	lesson_completed	33	2026-05-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2360	59	assessment_submitted	115	2026-06-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2361	59	session	42	2026-04-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2362	59	lesson_completed	87	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2363	59	course_started	30	2026-02-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2364	59	assessment_submitted	72	2026-04-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2365	59	lesson_completed	73	2026-01-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2366	59	course_started	46	2026-01-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2367	59	assessment_submitted	37	2026-04-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2368	59	lesson_completed	58	2026-01-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2369	59	assessment_submitted	20	2026-02-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2370	59	assessment_submitted	94	2026-05-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2371	59	assessment_submitted	81	2026-05-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2372	59	course_started	35	2026-06-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2373	59	assessment_submitted	62	2026-06-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2374	59	assessment_submitted	59	2026-06-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2375	59	lesson_completed	15	2026-04-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2376	59	assessment_submitted	68	2025-12-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2377	59	course_started	11	2026-03-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2378	59	lesson_completed	12	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2379	59	assessment_submitted	110	2026-03-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2380	59	session	108	2025-12-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2381	59	course_started	56	2026-03-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2382	59	session	68	2026-03-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2383	59	assessment_submitted	62	2026-02-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2384	59	session	79	2026-01-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2385	59	course_started	106	2026-04-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2386	60	session	32	2026-04-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2387	60	session	120	2026-01-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2388	60	course_started	45	2026-02-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2389	60	session	37	2026-03-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2390	60	lesson_completed	67	2026-01-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2391	60	lesson_completed	87	2026-02-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2392	60	course_started	60	2026-01-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2393	60	session	118	2026-02-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2394	60	course_started	77	2026-03-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2395	60	session	42	2026-04-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2396	60	assessment_submitted	87	2026-04-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2397	60	lesson_completed	80	2026-01-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2398	60	assessment_submitted	103	2025-12-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2399	60	lesson_completed	90	2026-03-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2400	60	lesson_completed	5	2026-01-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2401	60	course_started	77	2026-06-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2402	60	course_started	67	2026-03-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2403	60	lesson_completed	62	2026-06-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2404	60	assessment_submitted	48	2026-02-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2405	60	assessment_submitted	67	2026-02-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2406	60	assessment_submitted	39	2026-01-31 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2407	60	session	98	2026-05-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2408	60	assessment_submitted	12	2026-05-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2409	60	course_started	75	2026-04-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2410	60	lesson_completed	69	2026-01-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2411	60	assessment_submitted	50	2026-03-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2412	60	assessment_submitted	56	2026-01-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2413	60	course_started	98	2026-05-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2414	60	assessment_submitted	70	2026-05-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2415	61	course_started	101	2026-04-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2416	61	assessment_submitted	45	2026-02-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2417	61	session	88	2025-12-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2418	61	session	61	2026-03-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2419	61	lesson_completed	103	2026-02-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2420	61	assessment_submitted	115	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2421	61	session	50	2026-05-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2422	61	course_started	15	2026-04-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2423	61	course_started	114	2026-06-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2424	61	session	50	2026-03-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2425	61	course_started	7	2026-04-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2426	61	lesson_completed	115	2026-01-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2427	61	session	105	2026-03-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2428	61	course_started	117	2026-01-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2429	61	session	91	2026-04-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2430	61	course_started	77	2026-05-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2431	61	course_started	97	2026-03-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2432	61	session	105	2026-05-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2433	61	lesson_completed	32	2026-06-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2434	61	assessment_submitted	51	2026-05-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2435	61	session	39	2026-06-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2436	61	course_started	15	2026-02-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2437	61	session	87	2026-02-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2438	61	assessment_submitted	68	2026-03-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2439	61	lesson_completed	95	2025-12-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2440	61	course_started	23	2026-05-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2441	61	lesson_completed	99	2026-01-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2442	61	lesson_completed	21	2026-05-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2443	61	course_started	80	2026-05-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2444	61	assessment_submitted	65	2026-04-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2445	61	lesson_completed	66	2026-02-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2446	61	course_started	63	2026-02-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2447	61	lesson_completed	101	2026-03-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2448	61	session	81	2026-01-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2449	61	session	41	2026-04-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2450	61	assessment_submitted	82	2026-02-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2451	61	session	105	2026-05-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2452	61	session	87	2026-03-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2453	61	assessment_submitted	86	2026-03-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2454	61	session	45	2026-01-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2455	61	course_started	84	2025-12-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2456	61	assessment_submitted	56	2026-03-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2457	61	session	28	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2458	61	session	59	2026-04-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2459	61	course_started	112	2025-12-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2460	61	lesson_completed	54	2026-01-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2461	61	session	39	2026-04-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2462	61	session	71	2026-04-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2463	61	session	98	2026-05-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2464	61	course_started	31	2026-04-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2465	61	course_started	31	2026-01-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2466	61	session	28	2026-06-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2467	61	assessment_submitted	66	2026-01-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2468	61	assessment_submitted	114	2026-01-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2469	61	course_started	88	2026-03-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2470	61	lesson_completed	47	2026-04-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2471	61	lesson_completed	46	2026-01-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2472	61	course_started	5	2026-05-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	0001_01_01_000000_create_users_table	1
2	0001_01_01_000001_create_cache_table	1
3	0001_01_01_000002_create_jobs_table	1
4	2026_05_30_105149_create_teams_table	1
5	2026_05_30_105150_create_agents_table	1
6	2026_05_30_105150_create_courses_table	1
7	2026_05_30_105150_create_skills_table	1
8	2026_05_30_105151_create_agent_tasks_table	1
9	2026_05_30_105151_create_skill_assessments_table	1
10	2026_05_30_105152_create_user_preferences_table	1
11	2026_05_30_105708_create_enrollments_table	1
12	2026_05_30_105708_create_learning_activities_table	1
13	2026_05_30_110016_add_team_to_users_table	1
14	2026_05_31_000000_add_fleet_and_metrics_columns	1
15	2026_06_02_175020_create_personal_access_tokens_table	1
16	2026_06_11_000000_add_dashboard_query_indexes	1
\.


--
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.password_reset_tokens (email, token, created_at) FROM stdin;
\.


--
-- Data for Name: personal_access_tokens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.personal_access_tokens (id, tokenable_type, tokenable_id, name, token, abilities, last_used_at, expires_at, created_at, updated_at) FROM stdin;
1	App\\Models\\User	1	dashboard-web	9e921fbc5dcc427de6d4fc3cc20e978c39d3817111d07ca06145fcc946b8f8f9	["*"]	2026-06-11 15:29:04	\N	2026-06-11 14:23:40	2026-06-11 15:29:04
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.sessions (id, user_id, ip_address, user_agent, payload, last_activity) FROM stdin;
\.


--
-- Data for Name: skill_assessments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.skill_assessments (id, user_id, skill_id, score, assessed_at, created_at, updated_at) FROM stdin;
1	1	1	39	2026-05-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
2	1	8	80	2026-06-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
3	1	6	75	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
4	1	4	37	2026-03-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
5	3	7	58	2026-02-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
6	3	2	64	2026-02-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
7	3	7	78	2026-02-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
8	3	6	52	2025-12-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
9	3	6	35	2025-12-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
10	3	3	40	2026-03-31 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
11	3	2	76	2026-03-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
12	3	2	84	2026-02-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
13	3	8	44	2026-05-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
14	3	4	39	2025-12-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
15	3	6	47	2026-04-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
16	3	5	59	2026-04-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
17	4	5	87	2026-05-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
18	4	7	73	2026-06-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
19	4	5	55	2026-03-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
20	4	2	66	2025-12-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
21	4	7	65	2026-03-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
22	4	7	43	2026-04-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
23	4	7	88	2025-12-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
24	4	4	62	2026-03-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
25	4	8	58	2026-04-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
26	4	1	51	2026-05-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
27	4	2	88	2026-03-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
28	5	4	99	2026-05-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
29	5	4	64	2026-03-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
30	5	4	62	2026-04-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
31	5	3	68	2026-02-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
32	5	8	49	2026-02-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
33	5	5	47	2026-03-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
34	5	6	90	2026-04-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
35	5	6	85	2026-01-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
36	5	6	56	2025-12-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
37	5	8	75	2026-02-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
38	6	1	80	2026-03-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
39	6	1	36	2026-03-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
40	6	6	56	2026-04-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
41	6	4	57	2026-04-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
42	6	2	55	2026-02-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
43	6	1	94	2026-04-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
44	6	6	75	2025-12-31 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
45	6	7	98	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
46	6	8	71	2026-03-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
47	6	6	49	2026-05-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
48	6	6	63	2026-01-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
49	7	7	54	2026-01-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
50	7	5	96	2026-04-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
51	7	3	73	2026-06-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
52	7	4	38	2026-04-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
53	7	3	36	2026-06-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
54	7	8	61	2026-03-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
55	8	7	67	2026-05-31 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
56	8	4	59	2026-01-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
57	8	7	77	2025-12-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
58	8	6	41	2026-06-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
59	8	5	75	2026-05-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
60	8	3	67	2026-01-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
61	8	8	92	2026-04-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
62	10	1	63	2026-06-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
63	10	6	91	2025-12-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
64	10	8	74	2026-04-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
65	10	7	94	2026-02-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
66	10	3	66	2026-05-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
67	10	8	86	2026-01-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
68	10	8	61	2026-01-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
69	10	8	70	2026-06-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
70	10	4	87	2026-02-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
71	10	5	61	2026-03-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
72	10	7	81	2025-12-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
73	11	8	94	2026-04-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
74	11	3	41	2026-01-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
75	11	2	97	2026-01-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
76	11	6	59	2026-01-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
77	11	6	76	2025-12-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
78	11	2	72	2026-06-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
79	11	5	45	2026-06-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
80	11	7	83	2026-03-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
81	11	4	47	2026-02-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
82	12	7	51	2026-02-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
83	12	6	59	2026-05-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
84	12	1	65	2025-12-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
85	12	8	40	2026-04-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
86	12	4	39	2026-05-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
87	12	4	93	2026-02-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
88	12	1	92	2026-04-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
89	12	5	79	2026-02-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
90	12	7	55	2026-04-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
91	13	2	53	2026-04-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
92	13	2	38	2026-02-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
93	13	4	64	2026-05-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
94	13	6	40	2026-02-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
95	14	4	45	2025-12-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
96	14	8	55	2026-03-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
97	14	5	89	2025-12-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
98	14	1	66	2026-03-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
99	14	7	58	2026-02-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
100	14	5	93	2026-06-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
101	14	1	50	2026-04-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
102	14	5	68	2026-02-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
103	14	6	73	2026-01-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
104	15	1	48	2025-12-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
105	15	6	59	2026-05-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
106	15	8	49	2026-05-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
107	15	2	87	2026-01-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
108	15	5	89	2026-03-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
109	15	8	58	2026-05-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
110	15	6	42	2026-01-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
111	15	3	95	2025-12-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
112	15	7	67	2026-05-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
113	16	4	95	2025-12-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
114	16	4	68	2025-12-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
115	16	1	87	2026-02-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
116	16	4	46	2025-12-31 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
117	16	3	87	2026-05-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
118	17	4	65	2026-04-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
119	17	8	50	2026-01-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
120	17	3	65	2026-05-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
121	17	4	86	2026-06-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
122	17	5	40	2026-01-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
123	17	8	68	2025-12-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
124	17	4	61	2026-04-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
125	17	3	79	2025-12-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
126	17	8	89	2026-03-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
127	17	3	51	2026-06-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
128	17	4	98	2026-02-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
129	17	3	68	2026-02-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
130	18	8	65	2026-03-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
131	18	3	88	2026-03-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
132	18	6	50	2026-06-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
133	18	5	84	2026-05-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
134	18	3	98	2026-03-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
135	18	7	95	2026-04-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
136	19	5	51	2026-02-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
137	19	6	51	2026-03-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
138	19	1	69	2026-06-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
139	19	8	57	2026-04-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
140	19	3	79	2025-12-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
141	19	4	60	2026-05-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
142	19	8	64	2026-04-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
143	19	7	81	2026-01-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
144	19	8	78	2026-05-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
145	19	1	73	2026-04-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
146	19	5	48	2025-12-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
147	21	6	89	2026-01-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
148	21	8	55	2026-05-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
149	21	7	67	2026-02-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
150	21	5	41	2026-03-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
151	21	8	80	2026-06-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
152	21	6	58	2026-02-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
153	21	6	40	2026-02-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
154	21	1	79	2026-04-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
155	21	6	77	2026-05-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
156	21	6	50	2026-05-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
157	22	7	56	2026-04-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
158	22	2	89	2026-02-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
159	22	8	93	2026-03-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
160	22	3	85	2026-01-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
161	22	2	46	2026-03-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
162	22	1	98	2026-01-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
163	22	1	46	2026-01-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
164	23	4	67	2026-05-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
165	23	2	66	2026-04-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
166	23	4	66	2026-01-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
167	23	5	92	2026-06-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
168	23	1	71	2026-04-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
169	23	4	89	2026-03-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
170	23	3	60	2026-03-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
171	23	1	66	2026-04-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
172	23	1	68	2026-01-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
173	23	1	99	2026-01-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
174	24	3	57	2026-02-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
175	24	1	47	2026-03-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
176	24	4	58	2026-01-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
177	24	1	66	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
178	24	1	53	2026-01-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
179	24	2	58	2026-01-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
180	24	5	62	2026-01-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
181	24	1	52	2026-05-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
182	24	3	75	2026-03-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
183	24	8	48	2026-01-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
184	24	6	80	2026-05-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
185	24	7	85	2026-01-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
186	25	2	62	2026-05-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
187	25	3	59	2026-04-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
188	25	5	60	2025-12-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
189	25	2	77	2026-04-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
190	25	1	47	2026-02-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
191	25	6	53	2025-12-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
192	25	4	75	2025-12-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
193	25	8	63	2026-03-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
194	25	3	81	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
195	25	4	85	2026-01-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
196	25	7	38	2025-12-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
197	26	7	72	2026-03-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
198	26	8	72	2026-04-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
199	26	3	57	2026-03-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
200	26	7	66	2025-12-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
201	27	4	80	2026-02-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
202	27	8	44	2026-03-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
203	27	3	80	2026-03-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
204	27	3	54	2026-01-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
205	27	1	70	2026-01-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
206	27	3	94	2026-04-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
207	27	4	46	2026-01-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
208	27	3	98	2026-01-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
209	27	7	73	2026-03-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
210	27	4	41	2025-12-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
211	27	6	45	2026-01-31 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
212	28	7	46	2026-02-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
213	28	5	55	2026-04-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
214	28	7	60	2026-04-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
215	28	8	96	2026-04-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
216	28	8	37	2026-04-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
217	28	4	62	2026-04-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
218	28	3	44	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
219	28	4	64	2026-03-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
220	28	7	100	2026-03-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
221	28	1	92	2026-04-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
222	29	1	93	2026-03-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
223	29	1	38	2026-02-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
224	29	3	45	2026-04-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
225	29	4	83	2026-03-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
226	29	3	41	2026-02-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
227	29	6	84	2026-04-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
228	29	8	76	2026-01-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
229	29	3	74	2026-02-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
230	29	8	87	2026-02-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
231	29	3	89	2026-01-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
232	29	8	91	2026-01-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
233	29	6	47	2026-01-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
234	31	7	54	2026-02-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
235	31	4	72	2026-04-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
236	31	7	88	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
237	31	6	75	2026-04-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
238	31	7	52	2026-06-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
239	31	2	67	2026-06-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
240	31	1	75	2026-01-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
241	31	2	80	2026-03-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
242	31	2	97	2026-04-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
243	31	4	59	2026-05-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
244	31	4	88	2026-01-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
245	32	4	57	2026-04-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
246	32	7	98	2025-12-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
247	32	6	48	2026-03-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
248	32	6	40	2026-02-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
249	32	2	56	2026-02-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
250	32	8	35	2026-03-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
251	32	4	44	2026-04-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
252	32	5	68	2026-06-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
253	32	4	79	2026-05-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
254	32	6	74	2026-04-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
255	32	5	47	2026-02-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
256	32	5	87	2026-01-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
257	33	5	65	2026-02-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
258	33	3	56	2026-01-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
259	33	1	53	2026-02-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
260	33	4	55	2026-04-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
261	33	6	70	2026-04-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
262	33	1	83	2026-05-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
263	34	3	87	2026-01-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
264	34	7	52	2026-05-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
265	34	2	36	2026-02-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
266	34	8	83	2026-03-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
267	34	5	86	2026-05-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
268	34	6	52	2025-12-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
269	35	6	52	2026-01-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
270	35	8	76	2025-12-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
271	35	2	75	2026-05-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
272	35	7	62	2026-05-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
273	35	3	63	2026-04-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
274	35	5	55	2026-05-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
275	35	8	87	2026-03-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
276	35	3	56	2026-06-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
277	35	8	61	2026-02-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
278	35	3	62	2025-12-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
279	36	2	71	2025-12-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
280	36	2	85	2026-04-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
281	36	3	57	2026-04-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
282	36	6	71	2025-12-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
283	36	5	89	2026-04-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
284	36	6	83	2026-01-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
285	36	6	38	2026-03-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
286	36	2	42	2026-04-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
287	36	4	36	2026-01-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
288	36	3	52	2026-04-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
289	36	6	82	2026-05-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
290	36	4	66	2026-03-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
291	37	5	65	2025-12-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
292	37	6	75	2026-02-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
293	37	2	84	2026-01-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
294	37	4	73	2026-04-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
295	37	7	50	2026-05-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
296	37	1	57	2026-02-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
297	37	6	62	2026-04-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
298	37	2	99	2026-02-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
299	37	1	99	2026-05-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
300	37	1	39	2026-05-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
301	37	3	63	2026-05-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
302	37	4	90	2026-03-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
303	38	8	84	2025-12-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
304	38	7	36	2026-05-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
305	38	1	67	2025-12-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
306	38	5	75	2025-12-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
307	39	5	72	2026-04-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
308	39	6	80	2026-01-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
309	39	7	79	2026-01-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
310	39	4	86	2026-03-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
311	39	6	87	2026-03-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
312	39	2	45	2026-03-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
313	2	2	46	2026-04-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
314	2	1	91	2025-12-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
315	2	6	80	2026-06-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
316	2	8	40	2026-03-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
317	2	5	88	2026-03-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
318	2	5	48	2026-03-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
319	2	1	73	2026-01-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
320	2	6	42	2026-03-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
321	2	7	74	2025-12-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
322	9	7	61	2026-04-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
323	9	2	64	2026-01-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
324	9	5	95	2026-03-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
325	9	3	38	2026-03-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
326	9	2	67	2026-01-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
327	9	1	86	2026-02-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
328	9	1	77	2025-12-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
329	9	6	69	2026-02-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
330	20	7	69	2026-01-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
331	20	6	82	2026-03-11 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
332	20	5	88	2026-02-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
333	20	3	59	2026-02-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
334	20	6	65	2026-01-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
335	20	4	49	2026-03-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
336	20	4	84	2026-03-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
337	20	5	60	2026-02-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
338	20	5	99	2026-05-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
339	20	8	44	2025-12-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
340	30	1	60	2026-03-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
341	30	4	46	2026-04-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
342	30	2	78	2026-02-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
343	30	2	97	2026-04-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
344	30	2	72	2026-02-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
345	30	3	96	2026-06-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
346	40	6	70	2026-05-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
347	40	7	82	2026-01-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
348	40	4	80	2026-04-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
349	40	1	91	2026-05-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
350	40	7	52	2026-04-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
351	40	7	85	2026-01-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
352	41	8	50	2026-02-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
353	41	8	69	2026-05-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
354	41	6	81	2026-04-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
355	41	1	87	2026-05-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
356	41	6	98	2026-03-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
357	41	4	93	2026-04-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
358	41	3	52	2026-05-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
359	41	3	92	2026-01-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
360	41	4	53	2026-01-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
361	41	6	88	2026-03-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
362	41	3	50	2026-03-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
363	42	1	57	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
364	42	5	52	2025-12-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
365	42	5	94	2026-03-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
366	42	2	57	2026-03-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
367	42	8	44	2026-01-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
368	42	2	65	2026-02-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
369	42	3	75	2026-04-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
370	43	3	59	2026-04-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
371	43	6	58	2025-12-31 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
372	43	3	39	2026-06-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
373	43	5	94	2026-05-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
374	43	5	99	2026-03-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
375	43	1	37	2025-12-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
376	43	3	72	2026-03-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
377	43	7	65	2026-03-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
378	43	7	64	2026-05-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
379	43	3	66	2026-02-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
380	43	2	81	2026-01-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
381	44	6	82	2026-02-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
382	44	5	43	2026-04-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
383	44	7	79	2026-02-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
384	44	3	81	2026-04-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
385	44	3	97	2026-03-31 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
386	44	7	60	2026-05-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
387	44	5	35	2026-02-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
388	45	6	84	2026-05-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
389	45	2	84	2026-01-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
390	45	1	38	2026-04-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
391	45	4	84	2026-01-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
392	46	6	36	2026-05-31 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
393	46	2	38	2026-01-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
394	46	7	77	2026-06-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
395	46	6	41	2026-01-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
396	46	8	90	2026-02-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
397	46	8	39	2025-12-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
398	46	4	47	2026-04-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
399	46	7	44	2026-05-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
400	47	1	60	2026-04-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
401	47	2	57	2026-02-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
402	47	8	60	2026-05-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
403	47	7	76	2026-04-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
404	47	3	94	2026-06-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
405	47	4	93	2026-05-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
406	47	3	81	2026-05-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
407	47	7	48	2026-03-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
408	47	7	93	2026-05-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
409	48	7	85	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
410	48	2	81	2026-02-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
411	48	8	85	2025-12-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
412	48	2	98	2025-12-31 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
413	48	2	73	2026-04-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
414	48	5	54	2026-03-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
415	48	8	40	2026-02-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
416	48	7	65	2026-05-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
417	48	8	83	2026-02-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
418	48	6	39	2026-04-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
419	48	6	49	2026-04-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
420	48	7	60	2026-04-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
421	49	3	48	2026-01-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
422	49	7	87	2026-05-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
423	49	6	60	2025-12-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
424	49	6	73	2026-06-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
425	49	5	90	2026-05-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
426	50	4	92	2026-01-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
427	50	2	81	2025-12-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
428	50	4	82	2026-05-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
429	50	7	39	2026-03-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
430	51	5	75	2026-03-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
431	51	2	90	2026-02-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
432	51	3	63	2026-01-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
433	51	8	64	2026-01-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
434	52	8	74	2026-02-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
435	52	4	44	2026-02-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
436	52	1	54	2026-02-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
437	52	8	80	2025-12-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
438	52	2	92	2026-05-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
439	53	5	36	2026-03-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
440	53	8	89	2025-12-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
441	53	2	84	2026-03-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
442	53	5	52	2026-01-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
443	53	8	94	2026-04-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
444	53	1	77	2026-04-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
445	53	1	36	2026-05-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
446	53	4	47	2025-12-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
447	53	7	97	2026-04-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
448	53	3	75	2026-04-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
449	53	1	53	2026-02-22 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
450	53	2	49	2026-03-30 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
451	54	4	77	2026-05-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
452	54	7	48	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
453	54	1	78	2026-03-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
454	54	5	90	2025-12-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
455	54	5	75	2026-01-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
456	54	2	89	2025-12-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
457	54	4	94	2026-05-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
458	54	1	35	2026-03-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
459	54	7	68	2026-01-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
460	54	4	97	2026-06-01 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
461	54	1	69	2026-01-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
462	54	3	45	2026-04-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
463	55	4	40	2026-01-29 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
464	55	7	53	2026-02-14 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
465	55	5	71	2026-04-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
466	55	4	57	2025-12-31 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
467	55	6	59	2025-12-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
468	55	4	48	2026-01-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
469	55	4	75	2026-02-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
470	55	5	48	2026-04-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
471	55	1	39	2026-02-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
472	55	2	76	2026-03-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
473	55	2	63	2026-02-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
474	55	7	88	2026-01-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
475	56	3	56	2026-04-05 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
476	56	6	92	2025-12-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
477	56	7	58	2026-01-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
478	56	5	85	2025-12-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
479	56	1	84	2026-04-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
480	56	8	52	2026-02-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
481	56	6	91	2026-04-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
482	56	3	37	2026-05-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
483	56	1	64	2026-02-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
484	57	4	51	2026-05-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
485	57	7	92	2026-04-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
486	57	7	59	2026-01-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
487	57	7	47	2026-03-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
488	57	4	75	2026-03-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
489	57	4	85	2025-12-31 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
490	57	8	79	2026-06-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
491	57	5	65	2026-04-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
492	57	2	72	2026-05-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
493	58	6	48	2026-05-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
494	58	8	79	2026-04-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
495	58	4	70	2026-05-04 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
496	58	5	78	2026-06-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
497	58	4	37	2026-01-21 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
498	58	2	83	2026-03-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
499	58	6	52	2026-02-08 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
500	58	5	42	2026-04-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
501	58	2	95	2026-02-28 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
502	58	1	99	2026-03-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
503	59	7	98	2026-02-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
504	59	8	63	2025-12-18 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
505	59	7	80	2026-01-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
506	59	8	99	2026-01-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
507	59	8	67	2026-05-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
508	59	6	49	2026-04-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
509	59	2	70	2026-02-13 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
510	59	2	38	2026-04-19 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
511	59	7	84	2025-12-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
512	59	7	47	2026-03-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
513	59	3	39	2026-03-10 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
514	60	1	86	2026-06-03 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
515	60	5	80	2026-06-02 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
516	60	3	77	2026-03-23 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
517	60	7	54	2026-03-27 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
518	60	4	93	2026-05-12 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
519	60	6	84	2026-05-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
520	60	2	55	2026-04-09 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
521	60	1	78	2026-05-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
522	61	3	87	2025-12-20 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
523	61	6	47	2026-04-06 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
524	61	5	94	2026-04-25 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
525	61	2	100	2026-04-17 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
526	61	5	67	2026-05-07 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
527	61	4	70	2026-03-24 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
528	61	1	70	2025-12-16 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
529	61	1	97	2026-01-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
530	61	1	57	2026-02-15 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
531	61	7	56	2026-03-26 14:10:31	2026-06-11 14:10:31	2026-06-11 14:10:31
\.


--
-- Data for Name: skills; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.skills (id, name, created_at, updated_at) FROM stdin;
1	Laravel	2026-06-11 14:10:29	2026-06-11 14:10:29
2	React	2026-06-11 14:10:29	2026-06-11 14:10:29
3	TypeScript	2026-06-11 14:10:29	2026-06-11 14:10:29
4	Leadership	2026-06-11 14:10:29	2026-06-11 14:10:29
5	Communication	2026-06-11 14:10:29	2026-06-11 14:10:29
6	Product Design	2026-06-11 14:10:29	2026-06-11 14:10:29
7	AI	2026-06-11 14:10:29	2026-06-11 14:10:29
8	Data Analysis	2026-06-11 14:10:29	2026-06-11 14:10:29
\.


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.teams (id, name, created_at, updated_at) FROM stdin;
1	Product	2026-06-11 14:10:28	2026-06-11 14:10:28
2	Customer Success	2026-06-11 14:10:28	2026-06-11 14:10:28
3	Product	2026-06-11 14:10:28	2026-06-11 14:10:28
\.


--
-- Data for Name: user_preferences; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.user_preferences (id, user_id, widget, view_type, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, name, email, email_verified_at, password, remember_token, created_at, updated_at, team_id, role, title, status) FROM stdin;
1	Manager User	manager@example.com	2026-06-11 14:10:28	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	Wey07jwP0W	2026-06-11 14:10:29	2026-06-11 14:10:29	1	manager	L&D Manager	online
3	Eulalia Cremin	riley.shanahan@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	3aduuSHE8J	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Product Designer	online
4	Giovanni Armstrong DVM	chaya46@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	WPZEd1BO3S	2026-06-11 14:10:29	2026-06-11 14:10:29	1	member	Frontend Engineer	idle
5	Gustave Reynolds Jr.	virgie85@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	gAui2KVkKE	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Backend Engineer	idle
6	Prof. Leonardo McKenzie MD	haylie16@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	0oknnxlYDT	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	QA Engineer	online
7	Kyle Bernier	stephania.skiles@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	qK7XLhLamT	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Support Specialist	offline
8	Jaida Abbott	schultz.una@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	WH3jupyaHu	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Product Designer	offline
10	Imogene Hessel	ledner.anna@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	3hIW9z8OC0	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Engineering Manager	idle
11	Eliseo Monahan DVM	stroman.tyrique@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	6WhUVQFucG	2026-06-11 14:10:29	2026-06-11 14:10:29	1	member	Technical Writer	idle
12	Karen Botsford	dena39@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	88vh7gLdIv	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	QA Engineer	idle
13	Twila Collins I	herman.michelle@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	Kj02fJ9eeI	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Frontend Engineer	offline
14	Dameon Mayert	swuckert@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	xw5OI53MTp	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Product Designer	idle
15	Prof. Annie Pfannerstill	goyette.omari@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	Kh3MeU2JbE	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Backend Engineer	online
16	Ivory Kilback	cooper96@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	Y166ugbMf1	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Engineering Manager	offline
17	Mrs. Laurine Collins III	hbrakus@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	zUtemQb8Cf	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Frontend Engineer	idle
18	Alaina Ebert	roy83@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	4TM4GgJxs6	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Engineering Manager	online
19	Vivianne Auer	edaniel@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	UK4pTNeHSd	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Support Specialist	idle
21	Prof. Sophie Beahan	zmueller@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	oN2b9F5TMk	2026-06-11 14:10:29	2026-06-11 14:10:29	1	member	Technical Writer	online
22	Crystal Kutch	arielle.smith@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	qJ1gvYXmtp	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Support Specialist	idle
23	Ms. Iliana Jerde	jcronin@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	2J8WWOxV1q	2026-06-11 14:10:29	2026-06-11 14:10:29	1	member	Technical Writer	online
24	Dr. Maxie Schneider	pfannerstill.kaylin@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	C0aFSEJx8e	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	QA Engineer	online
25	Aubrey Boehm	fisher.melyna@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	M5u8GMXnJk	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Product Designer	online
26	Alfred Conn Jr.	lelia.konopelski@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	gI8zYu486Q	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Frontend Engineer	idle
27	Arch Wisozk V	sshanahan@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	xLgKjRVjZ5	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Backend Engineer	idle
28	Mrs. Eugenia Jast	belle.mcglynn@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	CxMYHL5Juk	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Engineering Manager	idle
29	Fredy Lang	ymetz@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	Ct7c6qU3ua	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Product Designer	offline
31	Mr. Van Mertz	cummerata.macy@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	gfXpXnFUId	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Data Analyst	online
32	Soledad Gutmann	kari54@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	zTLH42v7oN	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Support Specialist	online
33	Colton Smitham	jeffrey.heathcote@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	FnvK0lADOB	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Backend Engineer	online
34	Stephon Fisher	hahn.maximus@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	J7S694Ocwa	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	QA Engineer	online
35	Mrs. Summer Upton Jr.	eichmann.roosevelt@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	AMG5rvOTQL	2026-06-11 14:10:29	2026-06-11 14:10:29	1	member	Technical Writer	offline
36	Prof. Larue Langworth	snienow@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	8PHsEAIKqg	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Engineering Manager	idle
37	Prof. Lydia Wiegand	vsmith@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	lwnkBOOq9Z	2026-06-11 14:10:29	2026-06-11 14:10:29	1	member	Frontend Engineer	offline
38	Regan Becker	sanford45@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	XA0Zx5kCqV	2026-06-11 14:10:29	2026-06-11 14:10:29	1	member	Data Analyst	offline
39	Prof. Emanuel Kunde	cruickshank.nia@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	4m7SsbQeLh	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Data Analyst	online
2	Noemi Schoen DDS	crist.elza@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	L3UZEsh1KH	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Technical Writer	offline
9	Prof. Nicholaus Mann	jacobson.delta@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	2ZMekPFl5u	2026-06-11 14:10:29	2026-06-11 14:10:29	1	member	Data Analyst	idle
20	Breana Hills	cstokes@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	HE3JDCUrS0	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Data Analyst	offline
30	Lenna West	adah.dubuque@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	WlNaltylJw	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Data Analyst	online
40	Dr. Ezekiel Shanahan III	reginald84@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	pooySOHDGg	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Support Specialist	idle
41	Mr. Geovany Stehr MD	vschmitt@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	s49mcCFXHb	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Frontend Engineer	offline
42	Lawson Pacocha	brenna.runolfsdottir@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	bpzz7CZZEL	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Support Specialist	offline
43	Dr. Linwood Lakin DVM	kdeckow@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	pHvz2fJ2J6	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Technical Writer	offline
44	Dr. Mya Streich DDS	wunsch.maye@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	0BI9ek65ir	2026-06-11 14:10:29	2026-06-11 14:10:29	1	member	Product Designer	idle
45	Suzanne Homenick	breana71@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	mUl0qqARKt	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Backend Engineer	offline
46	Akeem Wilderman III	oma55@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	9Ik2BXsyEh	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Engineering Manager	offline
47	Alanis Ledner	rbrown@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	iVPNgsbaGW	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Backend Engineer	idle
48	Santina Tremblay Jr.	pattie41@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	BbzcGnrqLn	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Support Specialist	offline
49	Mallory Vandervort	davion.kilback@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	cXiRB2bRvX	2026-06-11 14:10:29	2026-06-11 14:10:29	2	member	Support Specialist	offline
50	Clementine Wisoky	zoey90@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	Hke6g7ZcZg	2026-06-11 14:10:29	2026-06-11 14:10:29	1	member	Product Designer	online
51	Ernie Quitzon	yadams@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	NVS7PV5xXb	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Product Designer	online
52	Otto Lueilwitz MD	mona82@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	3b1rUx5cBD	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Technical Writer	online
53	Mr. Arne Russel Jr.	astokes@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	uRfoZU2qAg	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Frontend Engineer	online
54	Kailee Yundt	cruickshank.jaiden@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	60KXmwloML	2026-06-11 14:10:29	2026-06-11 14:10:29	1	member	Engineering Manager	offline
55	Kirsten Gerlach	trystan25@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	XgaQUqSOJZ	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Technical Writer	offline
56	Devon Gerhold	hailee86@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	oT7so1cB19	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	QA Engineer	offline
57	Wilson Hermann	hlemke@example.org	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	OnzbPPwvdL	2026-06-11 14:10:29	2026-06-11 14:10:29	1	member	Technical Writer	online
58	Duncan Rice	henri22@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	gxhmacCSwn	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Product Designer	online
59	Miss Elza Wunsch	lowe.michelle@example.net	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	k87Oo29JcH	2026-06-11 14:10:29	2026-06-11 14:10:29	1	member	Support Specialist	idle
60	Ottis Cummings	simone.bergnaum@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	ZaTOBibdex	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Technical Writer	online
61	Elfrieda Okuneva	luis.jakubowski@example.com	2026-06-11 14:10:29	$2y$12$PwbzS21.N3A/ajV2ErhJwuiRz0CsutB/fIHtqDyrEnd8jjN.enUse	fK8HUuCkEY	2026-06-11 14:10:29	2026-06-11 14:10:29	3	member	Product Designer	online
\.


--
-- Name: agent_tasks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.agent_tasks_id_seq', 457, true);


--
-- Name: agents_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.agents_id_seq', 6, true);


--
-- Name: courses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.courses_id_seq', 25, true);


--
-- Name: enrollments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.enrollments_id_seq', 306, true);


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- Name: learning_activities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.learning_activities_id_seq', 2472, true);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.migrations_id_seq', 16, true);


--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.personal_access_tokens_id_seq', 1, true);


--
-- Name: skill_assessments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.skill_assessments_id_seq', 531, true);


--
-- Name: skills_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.skills_id_seq', 8, true);


--
-- Name: teams_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.teams_id_seq', 3, true);


--
-- Name: user_preferences_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.user_preferences_id_seq', 1, false);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 61, true);


--
-- Name: agent_tasks agent_tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agent_tasks
    ADD CONSTRAINT agent_tasks_pkey PRIMARY KEY (id);


--
-- Name: agents agents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agents
    ADD CONSTRAINT agents_pkey PRIMARY KEY (id);


--
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- Name: courses courses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.courses
    ADD CONSTRAINT courses_pkey PRIMARY KEY (id);


--
-- Name: enrollments enrollments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_pkey PRIMARY KEY (id);


--
-- Name: enrollments enrollments_user_id_course_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_user_id_course_id_unique UNIQUE (user_id, course_id);


--
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- Name: learning_activities learning_activities_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.learning_activities
    ADD CONSTRAINT learning_activities_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- Name: personal_access_tokens personal_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id);


--
-- Name: personal_access_tokens personal_access_tokens_token_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_token_unique UNIQUE (token);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: skill_assessments skill_assessments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.skill_assessments
    ADD CONSTRAINT skill_assessments_pkey PRIMARY KEY (id);


--
-- Name: skills skills_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.skills
    ADD CONSTRAINT skills_pkey PRIMARY KEY (id);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (id);


--
-- Name: user_preferences user_preferences_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_preferences
    ADD CONSTRAINT user_preferences_pkey PRIMARY KEY (id);


--
-- Name: user_preferences user_preferences_user_id_widget_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_preferences
    ADD CONSTRAINT user_preferences_user_id_widget_unique UNIQUE (user_id, widget);


--
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: agent_tasks_agent_id_completed_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX agent_tasks_agent_id_completed_at_index ON public.agent_tasks USING btree (agent_id, completed_at);


--
-- Name: agent_tasks_status_completed_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX agent_tasks_status_completed_at_index ON public.agent_tasks USING btree (status, completed_at);


--
-- Name: cache_expiration_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX cache_expiration_index ON public.cache USING btree (expiration);


--
-- Name: cache_locks_expiration_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX cache_locks_expiration_index ON public.cache_locks USING btree (expiration);


--
-- Name: enrollments_completed_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX enrollments_completed_at_index ON public.enrollments USING btree (completed_at);


--
-- Name: enrollments_course_id_created_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX enrollments_course_id_created_at_index ON public.enrollments USING btree (course_id, created_at);


--
-- Name: enrollments_due_date_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX enrollments_due_date_index ON public.enrollments USING btree (due_date);


--
-- Name: failed_jobs_connection_queue_failed_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX failed_jobs_connection_queue_failed_at_index ON public.failed_jobs USING btree (connection, queue, failed_at);


--
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- Name: learning_activities_occurred_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX learning_activities_occurred_at_index ON public.learning_activities USING btree (occurred_at);


--
-- Name: learning_activities_user_id_occurred_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX learning_activities_user_id_occurred_at_index ON public.learning_activities USING btree (user_id, occurred_at);


--
-- Name: personal_access_tokens_expires_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX personal_access_tokens_expires_at_index ON public.personal_access_tokens USING btree (expires_at);


--
-- Name: personal_access_tokens_tokenable_type_tokenable_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX personal_access_tokens_tokenable_type_tokenable_id_index ON public.personal_access_tokens USING btree (tokenable_type, tokenable_id);


--
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- Name: skill_assessments_assessed_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX skill_assessments_assessed_at_index ON public.skill_assessments USING btree (assessed_at);


--
-- Name: skill_assessments_user_id_assessed_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX skill_assessments_user_id_assessed_at_index ON public.skill_assessments USING btree (user_id, assessed_at);


--
-- Name: agent_tasks agent_tasks_agent_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agent_tasks
    ADD CONSTRAINT agent_tasks_agent_id_foreign FOREIGN KEY (agent_id) REFERENCES public.agents(id);


--
-- Name: agents agents_team_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agents
    ADD CONSTRAINT agents_team_id_foreign FOREIGN KEY (team_id) REFERENCES public.teams(id);


--
-- Name: enrollments enrollments_course_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_course_id_foreign FOREIGN KEY (course_id) REFERENCES public.courses(id);


--
-- Name: enrollments enrollments_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: learning_activities learning_activities_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.learning_activities
    ADD CONSTRAINT learning_activities_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: skill_assessments skill_assessments_skill_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.skill_assessments
    ADD CONSTRAINT skill_assessments_skill_id_foreign FOREIGN KEY (skill_id) REFERENCES public.skills(id);


--
-- Name: skill_assessments skill_assessments_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.skill_assessments
    ADD CONSTRAINT skill_assessments_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: user_preferences user_preferences_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_preferences
    ADD CONSTRAINT user_preferences_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: users users_team_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_team_id_foreign FOREIGN KEY (team_id) REFERENCES public.teams(id);


--
-- PostgreSQL database dump complete
--

\unrestrict SPz0fokHlfvh5a9ghhnJDp5BmF80i3mtEy3rcuSQFfgWnchJSKHTDgQRGZUE0XH

