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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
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
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 646);
INSERT INTO public.games VALUES (2, 1, 635);
INSERT INTO public.games VALUES (3, 2, 480);
INSERT INTO public.games VALUES (4, 2, 52);
INSERT INTO public.games VALUES (5, 1, 965);
INSERT INTO public.games VALUES (6, 1, 648);
INSERT INTO public.games VALUES (7, 1, 205);
INSERT INTO public.games VALUES (8, 3, 346);
INSERT INTO public.games VALUES (9, 3, 292);
INSERT INTO public.games VALUES (10, 4, 209);
INSERT INTO public.games VALUES (11, 4, 205);
INSERT INTO public.games VALUES (12, 3, 577);
INSERT INTO public.games VALUES (13, 3, 775);
INSERT INTO public.games VALUES (14, 3, 601);
INSERT INTO public.games VALUES (15, 5, 24);
INSERT INTO public.games VALUES (16, 5, 378);
INSERT INTO public.games VALUES (17, 6, 183);
INSERT INTO public.games VALUES (18, 6, 783);
INSERT INTO public.games VALUES (19, 5, 464);
INSERT INTO public.games VALUES (20, 5, 672);
INSERT INTO public.games VALUES (21, 5, 668);
INSERT INTO public.games VALUES (22, 8, 959);
INSERT INTO public.games VALUES (23, 8, 421);
INSERT INTO public.games VALUES (24, 9, 298);
INSERT INTO public.games VALUES (25, 9, 416);
INSERT INTO public.games VALUES (26, 8, 769);
INSERT INTO public.games VALUES (27, 8, 261);
INSERT INTO public.games VALUES (28, 8, 672);
INSERT INTO public.games VALUES (29, 10, 397);
INSERT INTO public.games VALUES (30, 10, 850);
INSERT INTO public.games VALUES (31, 11, 359);
INSERT INTO public.games VALUES (32, 11, 138);
INSERT INTO public.games VALUES (33, 10, 915);
INSERT INTO public.games VALUES (34, 10, 791);
INSERT INTO public.games VALUES (35, 10, 686);
INSERT INTO public.games VALUES (36, 12, 460);
INSERT INTO public.games VALUES (37, 12, 623);
INSERT INTO public.games VALUES (38, 13, 334);
INSERT INTO public.games VALUES (39, 13, 500);
INSERT INTO public.games VALUES (40, 12, 333);
INSERT INTO public.games VALUES (41, 12, 866);
INSERT INTO public.games VALUES (42, 12, 652);
INSERT INTO public.games VALUES (43, 14, 698);
INSERT INTO public.games VALUES (44, 14, 86);
INSERT INTO public.games VALUES (45, 15, 763);
INSERT INTO public.games VALUES (46, 15, 18);
INSERT INTO public.games VALUES (47, 14, 152);
INSERT INTO public.games VALUES (48, 14, 14);
INSERT INTO public.games VALUES (49, 14, 386);
INSERT INTO public.games VALUES (50, 16, 50);
INSERT INTO public.games VALUES (51, 16, 967);
INSERT INTO public.games VALUES (52, 17, 1000);
INSERT INTO public.games VALUES (53, 17, 41);
INSERT INTO public.games VALUES (54, 16, 202);
INSERT INTO public.games VALUES (55, 16, 157);
INSERT INTO public.games VALUES (56, 16, 836);
INSERT INTO public.games VALUES (57, 18, 666);
INSERT INTO public.games VALUES (58, 18, 379);
INSERT INTO public.games VALUES (59, 19, 291);
INSERT INTO public.games VALUES (60, 19, 169);
INSERT INTO public.games VALUES (61, 18, 880);
INSERT INTO public.games VALUES (62, 18, 842);
INSERT INTO public.games VALUES (63, 18, 217);
INSERT INTO public.games VALUES (64, 20, 232);
INSERT INTO public.games VALUES (65, 20, 653);
INSERT INTO public.games VALUES (66, 21, 270);
INSERT INTO public.games VALUES (67, 21, 959);
INSERT INTO public.games VALUES (68, 20, 687);
INSERT INTO public.games VALUES (69, 20, 68);
INSERT INTO public.games VALUES (70, 20, 378);
INSERT INTO public.games VALUES (71, 22, 213);
INSERT INTO public.games VALUES (72, 22, 356);
INSERT INTO public.games VALUES (73, 23, 421);
INSERT INTO public.games VALUES (74, 23, 894);
INSERT INTO public.games VALUES (75, 22, 457);
INSERT INTO public.games VALUES (76, 22, 889);
INSERT INTO public.games VALUES (77, 22, 787);
INSERT INTO public.games VALUES (78, 24, 309);
INSERT INTO public.games VALUES (79, 24, 313);
INSERT INTO public.games VALUES (80, 25, 475);
INSERT INTO public.games VALUES (81, 25, 334);
INSERT INTO public.games VALUES (82, 24, 971);
INSERT INTO public.games VALUES (83, 24, 849);
INSERT INTO public.games VALUES (84, 24, 509);
INSERT INTO public.games VALUES (85, 26, 570);
INSERT INTO public.games VALUES (86, 26, 451);
INSERT INTO public.games VALUES (87, 27, 730);
INSERT INTO public.games VALUES (88, 27, 812);
INSERT INTO public.games VALUES (89, 26, 170);
INSERT INTO public.games VALUES (90, 26, 775);
INSERT INTO public.games VALUES (91, 26, 307);
INSERT INTO public.games VALUES (92, 28, 974);
INSERT INTO public.games VALUES (93, 28, 297);
INSERT INTO public.games VALUES (94, 29, 846);
INSERT INTO public.games VALUES (95, 29, 969);
INSERT INTO public.games VALUES (96, 28, 173);
INSERT INTO public.games VALUES (97, 28, 291);
INSERT INTO public.games VALUES (98, 28, 492);
INSERT INTO public.games VALUES (99, 30, 781);
INSERT INTO public.games VALUES (100, 30, 919);
INSERT INTO public.games VALUES (101, 31, 275);
INSERT INTO public.games VALUES (102, 31, 345);
INSERT INTO public.games VALUES (103, 30, 361);
INSERT INTO public.games VALUES (104, 30, 228);
INSERT INTO public.games VALUES (105, 30, 937);
INSERT INTO public.games VALUES (106, 32, 300);
INSERT INTO public.games VALUES (107, 32, 783);
INSERT INTO public.games VALUES (108, 33, 95);
INSERT INTO public.games VALUES (109, 33, 745);
INSERT INTO public.games VALUES (110, 32, 873);
INSERT INTO public.games VALUES (111, 32, 617);
INSERT INTO public.games VALUES (112, 32, 393);
INSERT INTO public.games VALUES (113, 34, 60);
INSERT INTO public.games VALUES (114, 34, 40);
INSERT INTO public.games VALUES (115, 35, 800);
INSERT INTO public.games VALUES (116, 35, 609);
INSERT INTO public.games VALUES (117, 34, 482);
INSERT INTO public.games VALUES (118, 34, 808);
INSERT INTO public.games VALUES (119, 34, 121);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1796130434455');
INSERT INTO public.users VALUES (2, 'user_1796130434454');
INSERT INTO public.users VALUES (3, 'user_1796130466292');
INSERT INTO public.users VALUES (4, 'user_1796130466291');
INSERT INTO public.users VALUES (5, 'user_1796130913876');
INSERT INTO public.users VALUES (6, 'user_1796130913875');
INSERT INTO public.users VALUES (7, 'loveyou');
INSERT INTO public.users VALUES (8, 'user_1796131491570');
INSERT INTO public.users VALUES (9, 'user_1796131491569');
INSERT INTO public.users VALUES (10, 'user_1796131544698');
INSERT INTO public.users VALUES (11, 'user_1796131544697');
INSERT INTO public.users VALUES (12, 'user_1796131568203');
INSERT INTO public.users VALUES (13, 'user_1796131568202');
INSERT INTO public.users VALUES (14, 'user_1796131633601');
INSERT INTO public.users VALUES (15, 'user_1796131633600');
INSERT INTO public.users VALUES (16, 'user_1796131685363');
INSERT INTO public.users VALUES (17, 'user_1796131685362');
INSERT INTO public.users VALUES (18, 'user_1796131722207');
INSERT INTO public.users VALUES (19, 'user_1796131722206');
INSERT INTO public.users VALUES (20, 'user_1796132097456');
INSERT INTO public.users VALUES (21, 'user_1796132097455');
INSERT INTO public.users VALUES (22, 'user_1796132106648');
INSERT INTO public.users VALUES (23, 'user_1796132106647');
INSERT INTO public.users VALUES (24, 'user_1796132182683');
INSERT INTO public.users VALUES (25, 'user_1796132182682');
INSERT INTO public.users VALUES (26, 'user_1796132234151');
INSERT INTO public.users VALUES (27, 'user_1796132234150');
INSERT INTO public.users VALUES (28, 'user_1796132305721');
INSERT INTO public.users VALUES (29, 'user_1796132305720');
INSERT INTO public.users VALUES (30, 'user_1796132481658');
INSERT INTO public.users VALUES (31, 'user_1796132481657');
INSERT INTO public.users VALUES (32, 'user_1796132513281');
INSERT INTO public.users VALUES (33, 'user_1796132513280');
INSERT INTO public.users VALUES (34, 'user_1796132523287');
INSERT INTO public.users VALUES (35, 'user_1796132523286');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 119, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 35, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

