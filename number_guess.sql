--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    name character varying(22),
    games_played integer,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Manolo', 4, 1);
INSERT INTO public.users VALUES (4, 'user_1768669251654', 1, NULL);
INSERT INTO public.users VALUES (3, 'user_1768669251655', 3, NULL);
INSERT INTO public.users VALUES (5, 'gol', 0, NULL);
INSERT INTO public.users VALUES (7, 'user_1768669684405', 1, NULL);
INSERT INTO public.users VALUES (23, 'user_1768670226526', 2, NULL);
INSERT INTO public.users VALUES (6, 'user_1768669684406', 4, NULL);
INSERT INTO public.users VALUES (9, 'user_1768669742901', 1, NULL);
INSERT INTO public.users VALUES (22, 'user_1768670226527', 5, NULL);
INSERT INTO public.users VALUES (8, 'user_1768669742902', 4, NULL);
INSERT INTO public.users VALUES (11, 'user_1768669758614', 1, NULL);
INSERT INTO public.users VALUES (10, 'user_1768669758615', 4, NULL);
INSERT INTO public.users VALUES (13, 'user_1768669814686', 1, NULL);
INSERT INTO public.users VALUES (25, 'user_1768670250238', 2, NULL);
INSERT INTO public.users VALUES (12, 'user_1768669814687', 4, NULL);
INSERT INTO public.users VALUES (24, 'user_1768670250239', 5, NULL);
INSERT INTO public.users VALUES (15, 'user_1768669898881', 2, NULL);
INSERT INTO public.users VALUES (14, 'user_1768669898882', 5, NULL);
INSERT INTO public.users VALUES (17, 'user_1768669951887', 2, NULL);
INSERT INTO public.users VALUES (16, 'user_1768669951888', 5, NULL);
INSERT INTO public.users VALUES (27, 'user_1768670388716', 2, 317);
INSERT INTO public.users VALUES (19, 'user_1768669979918', 2, NULL);
INSERT INTO public.users VALUES (26, 'user_1768670388717', 5, 201);
INSERT INTO public.users VALUES (18, 'user_1768669979919', 5, NULL);
INSERT INTO public.users VALUES (21, 'user_1768670060429', 2, NULL);
INSERT INTO public.users VALUES (20, 'user_1768670060430', 5, NULL);
INSERT INTO public.users VALUES (29, 'user_1768670417548', 2, 232);
INSERT INTO public.users VALUES (28, 'user_1768670417549', 5, 59);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 29, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- PostgreSQL database dump complete
--

