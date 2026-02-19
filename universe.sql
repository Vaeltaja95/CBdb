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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: d; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.d (
    d_id integer NOT NULL,
    name character varying(50),
    abc integer NOT NULL
);


ALTER TABLE public.d OWNER TO freecodecamp;

--
-- Name: d_d_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.d_d_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.d_d_id_seq OWNER TO freecodecamp;

--
-- Name: d_d_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.d_d_id_seq OWNED BY public.d.d_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    age_in_millions integer,
    galaxy_type text,
    is_dead boolean,
    name character varying(50) NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    moon_type text,
    planet_id integer,
    age integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    star_id integer,
    name character varying(50) NOT NULL,
    age integer,
    planet_type text
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    galaxy_id integer,
    name character varying(50) NOT NULL,
    age integer,
    star_type text,
    is_dead boolean,
    distance_from_earth numeric(16,2)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: d d_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.d ALTER COLUMN d_id SET DEFAULT nextval('public.d_d_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: d; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.d VALUES (2, 'a', 1);
INSERT INTO public.d VALUES (3, 'b', 2);
INSERT INTO public.d VALUES (4, 'c', 3);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 10000, 'barred spiral', false, 'Andromeda');
INSERT INTO public.galaxy VALUES (4, 1000, 'peculiar', false, 'Atoms-for-Peace');
INSERT INTO public.galaxy VALUES (2, 300, 'galaxy pair', false, 'Antennae Galaxies');
INSERT INTO public.galaxy VALUES (3, 10000, 'irregular dwarf', false, 'Aquarius Dwarf');
INSERT INTO public.galaxy VALUES (5, NULL, 'unbarred spiral', false, 'Backward');
INSERT INTO public.galaxy VALUES (6, NULL, 'barred irregular', false, 'Barnards Galaxy');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (2, 'Moon', NULL, 1, NULL);
INSERT INTO public.moon VALUES (3, 'Phobos', NULL, 1, NULL);
INSERT INTO public.moon VALUES (4, 'Deimos', NULL, 1, NULL);
INSERT INTO public.moon VALUES (5, 'Io', NULL, 1, NULL);
INSERT INTO public.moon VALUES (6, 'Europa', NULL, 1, NULL);
INSERT INTO public.moon VALUES (7, 'Ganymede', NULL, 1, NULL);
INSERT INTO public.moon VALUES (8, 'Callisto', NULL, 1, NULL);
INSERT INTO public.moon VALUES (9, 'Amalthea', NULL, 1, NULL);
INSERT INTO public.moon VALUES (10, 'Thebe', NULL, 1, NULL);
INSERT INTO public.moon VALUES (11, 'Himalia', NULL, 1, NULL);
INSERT INTO public.moon VALUES (12, 'Titan', NULL, 1, NULL);
INSERT INTO public.moon VALUES (13, 'Rhea', NULL, 1, NULL);
INSERT INTO public.moon VALUES (14, 'Iapetus', NULL, 1, NULL);
INSERT INTO public.moon VALUES (15, 'Dione', NULL, 1, NULL);
INSERT INTO public.moon VALUES (16, 'Tethys', NULL, 1, NULL);
INSERT INTO public.moon VALUES (17, 'Enceladus', NULL, 1, NULL);
INSERT INTO public.moon VALUES (18, 'Mimas', NULL, 1, NULL);
INSERT INTO public.moon VALUES (19, 'Hyperion', NULL, 1, NULL);
INSERT INTO public.moon VALUES (20, 'Phoebe', NULL, 1, NULL);
INSERT INTO public.moon VALUES (21, 'Janus', NULL, 1, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'WISE 0146+4234 B†', NULL, NULL);
INSERT INTO public.planet VALUES (2, 1, 'WISE J0336-0143 B†', NULL, NULL);
INSERT INTO public.planet VALUES (3, 1, 'Alpha Centauri Ab', NULL, NULL);
INSERT INTO public.planet VALUES (4, 1, 'CFBDSIR J145829+101343 b', NULL, NULL);
INSERT INTO public.planet VALUES (5, 1, 'HD 206893 c', NULL, NULL);
INSERT INTO public.planet VALUES (6, 1, 'HD 206893 B†', NULL, NULL);
INSERT INTO public.planet VALUES (7, 1, 'WISE 1217+1626 A b', NULL, NULL);
INSERT INTO public.planet VALUES (8, 1, 'AF Lep b', NULL, NULL);
INSERT INTO public.planet VALUES (9, 1, 'Beta Pictoris b', NULL, NULL);
INSERT INTO public.planet VALUES (10, 1, '51 Eridani b', NULL, NULL);
INSERT INTO public.planet VALUES (11, 1, 'HR 8799 e', NULL, NULL);
INSERT INTO public.planet VALUES (12, 1, 'HR 8799 d', NULL, NULL);
INSERT INTO public.planet VALUES (13, 1, 'HR 8799 c', NULL, NULL);
INSERT INTO public.planet VALUES (14, 1, 'HR 8799 b', NULL, NULL);
INSERT INTO public.planet VALUES (15, 1, '2M J044144 b†', NULL, NULL);
INSERT INTO public.planet VALUES (16, 1, 'WISE 1711+3500 B', NULL, NULL);
INSERT INTO public.planet VALUES (17, 1, 'HIP 99770 b', NULL, NULL);
INSERT INTO public.planet VALUES (18, 1, 'WISE 1711+3500 B', NULL, NULL);
INSERT INTO public.planet VALUES (19, 1, 'HD 135344Ab', NULL, NULL);
INSERT INTO public.planet VALUES (20, 1, 'HIP 21152 b', NULL, NULL);
INSERT INTO public.planet VALUES (21, 1, '14 Herculis c', NULL, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 6, 'WR-12', NULL, 'WR', NULL, 1.54);
INSERT INTO public.star VALUES (2, 5, 'SN 2019so', NULL, NULL, true, 200.00);
INSERT INTO public.star VALUES (3, 2, 'SN 2007sr', NULL, NULL, true, 72.70);
INSERT INTO public.star VALUES (4, 1, 'SN 1885A', NULL, NULL, true, 2.60);
INSERT INTO public.star VALUES (5, 3, 'Dabih', NULL, NULL, false, 0.00);
INSERT INTO public.star VALUES (6, 4, 'Beta Aquarii', NULL, NULL, false, 0.00);


--
-- Name: d_d_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.d_d_id_seq', 4, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 21, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: d d_abc_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.d
    ADD CONSTRAINT d_abc_key UNIQUE (abc);


--
-- Name: d d_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.d
    ADD CONSTRAINT d_pkey PRIMARY KEY (d_id);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

