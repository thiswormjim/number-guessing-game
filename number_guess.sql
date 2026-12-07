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
-- Name: user_data; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.user_data (
    username character varying(22) NOT NULL,
    games_played integer NOT NULL,
    best_game integer NOT NULL
);


ALTER TABLE public.user_data OWNER TO freecodecamp;

--
-- Data for Name: user_data; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.user_data VALUES ('user_1796605255409', 5, 356);
INSERT INTO public.user_data VALUES ('user_1796605210991', 2, 616);
INSERT INTO public.user_data VALUES ('user_1796605210992', 5, 149);
INSERT INTO public.user_data VALUES ('user_1796605220982', 2, 573);
INSERT INTO public.user_data VALUES ('user_1796605220983', 5, 19);
INSERT INTO public.user_data VALUES ('user_1796605228799', 2, 595);
INSERT INTO public.user_data VALUES ('user_1796605228800', 5, 106);
INSERT INTO public.user_data VALUES ('user_1796605232533', 2, 525);
INSERT INTO public.user_data VALUES ('user_1796605232534', 5, 133);
INSERT INTO public.user_data VALUES ('user_1796605235790', 2, 106);
INSERT INTO public.user_data VALUES ('user_1796605235791', 5, 72);
INSERT INTO public.user_data VALUES ('user_1796605239556', 2, 393);
INSERT INTO public.user_data VALUES ('user_1796605239557', 5, 137);
INSERT INTO public.user_data VALUES ('user_1796605244940', 2, 373);
INSERT INTO public.user_data VALUES ('user_1796605244941', 5, 286);
INSERT INTO public.user_data VALUES ('user_1796605248368', 2, 139);
INSERT INTO public.user_data VALUES ('user_1796605248369', 5, 280);
INSERT INTO public.user_data VALUES ('user_1796605251693', 2, 419);
INSERT INTO public.user_data VALUES ('user_1796605251695', 5, 53);
INSERT INTO public.user_data VALUES ('user_1796605255408', 2, 403);


--
-- Name: user_data user_data_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.user_data
    ADD CONSTRAINT user_data_pkey PRIMARY KEY (username);


--
-- PostgreSQL database dump complete
--

