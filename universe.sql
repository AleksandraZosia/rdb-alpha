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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    discovery_desc text,
    num_of_starts numeric(12,0),
    age_in_million_of_years numeric(12,0)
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
    name character varying(30) NOT NULL,
    discovery_desc text,
    planet_id integer,
    age_in_million_of_years integer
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
    name character varying(30) NOT NULL,
    discovery_desc text,
    num_of_moons integer,
    star_id integer,
    has_life boolean,
    planet_types_id integer,
    age_in_million_of_years numeric(12,0)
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
-- Name: planet_types; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_types (
    planet_types_id integer NOT NULL,
    name character varying(40) NOT NULL,
    is_common boolean
);


ALTER TABLE public.planet_types OWNER TO freecodecamp;

--
-- Name: planet_types_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_types_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_types_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_types_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_types_type_id_seq OWNED BY public.planet_types.planet_types_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    discovery_desc text,
    galaxy_id integer,
    is_spherical boolean,
    age_in_million_of_years numeric(12,0)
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
-- Name: planet_types planet_types_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types ALTER COLUMN planet_types_id SET DEFAULT nextval('public.planet_types_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Known since antiquity; recognized as a galaxy in the 1920s when Edwin Hubble showed it lies outside the Milky Way’s dust clouds', 400, 13600);
INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy', 'First recorded in 964 AD by Persian astronomer Abd al-Rahman al-Sufi; confirmed as a separate galaxy in 1924', 100000, 10000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum Galaxy', 'Documented by Giovanni Battista Hodierna in the 1650s', 40, 11000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool Galaxy', 'Discovered by Charles Messier in 1773', 100, 13000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero Galaxy', 'Observed by Pierre Méchain in 1781', 800, 13000);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Visible to the naked eye; known to ancient southern-hemisphere cultures', 30, 13000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Known since antiquity; visible to the naked eye', 3, 4500);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Discovered by Asaph Hall in 1877', 4, 4500);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Discovered by Asaph Hall in 1877', 4, 4500);
INSERT INTO public.moon VALUES (4, 'Io', 'Discovered by Galileo Galilei in 1610', 5, 4500);
INSERT INTO public.moon VALUES (5, 'Europa', 'Discovered by Galileo Galilei in 1610', 5, 4500);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Discovered by Galileo Galilei in 1610', 5, 4500);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Discovered by Galileo Galilei in 1610', 5, 4500);
INSERT INTO public.moon VALUES (8, 'Mimas', 'Discovered by William Herschel in 1789', 6, 4500);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Discovered by William Herschel in 1789', 6, 4500);
INSERT INTO public.moon VALUES (10, 'Tethys', 'Discovered by Giovanni Cassini in 1684', 6, 4500);
INSERT INTO public.moon VALUES (11, 'Dione', 'Discovered by Giovanni Cassini in 1684', 6, 4500);
INSERT INTO public.moon VALUES (12, 'Rhea', 'Discovered by Giovanni Cassini in 1672', 6, 4500);
INSERT INTO public.moon VALUES (13, 'Titan', 'Discovered by Christiaan Huygens in 1655', 6, 4500);
INSERT INTO public.moon VALUES (14, 'Iapetus', 'Discovered by Giovanni Cassini in 1671', 6, 4500);
INSERT INTO public.moon VALUES (15, 'Triton', 'Discovered by William Lassell in 1846', 10, 4500);
INSERT INTO public.moon VALUES (16, 'Nereid', 'Discovered by Gerard Kuiper in 1949', 10, 4500);
INSERT INTO public.moon VALUES (17, 'Oberon', 'Discovered by William Herschel in 1787', 9, 4500);
INSERT INTO public.moon VALUES (18, 'Titania', 'Discovered by William Herschel in 1787', 9, 4500);
INSERT INTO public.moon VALUES (19, 'Umbriel', 'Discovered by William Lassell in 1851', 9, 4500);
INSERT INTO public.moon VALUES (20, 'Ariel', 'Discovered by William Lassell in 1851', 9, 4500);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Known since antiquity; observed by ancient astronomers', 0, 1, false, 1, 4500);
INSERT INTO public.planet VALUES (2, 'Venus', 'Known since antiquity; one of the brightest objects in the sky', 0, 1, false, 1, 4500);
INSERT INTO public.planet VALUES (3, 'Earth', 'Known since antiquity', 1, 1, true, 1, 4540);
INSERT INTO public.planet VALUES (4, 'Mars', 'Known since antiquity; moons discovered in 1877', 2, 1, true, 1, 4600);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Known since antiquity; major moons discovered by Galileo (1610)', 95, 1, false, 2, 4600);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Known since antiquity; rings observed in 1610', 146, 1, false, 2, 4500);
INSERT INTO public.planet VALUES (7, 'Sirius Ab', 'nferred from orbital irregularities (candidate planet)', NULL, 2, false, 2, 10000);
INSERT INTO public.planet VALUES (8, 'Betelgeuse b', 'Suspected based on stellar motion; not yet confirmed', NULL, 3, false, 2, 10000);
INSERT INTO public.planet VALUES (9, 'Uranus', 'Discovered by William Herschel in 1781', 27, 1, false, 5, 4500);
INSERT INTO public.planet VALUES (10, 'Neptune', 'Predicted mathematically and observed in 1846', 14, 1, false, 5, 4500);
INSERT INTO public.planet VALUES (11, 'Pluto', 'Discovered by Clyde Tombaugh in 1930', 5, 1, false, 6, 4500);
INSERT INTO public.planet VALUES (12, 'Eris', 'Discovered in 2005; discovery led to Pluto’s reclassification', 1, 1, false, 6, 4500);
INSERT INTO public.planet VALUES (13, 'Haumea', 'Discovered in 2004; notable for its elongated shape', 2, 1, false, 6, 4500);


--
-- Data for Name: planet_types; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_types VALUES (1, 'terrestial', true);
INSERT INTO public.planet_types VALUES (2, 'gas_giant', true);
INSERT INTO public.planet_types VALUES (3, 'super_earth', false);
INSERT INTO public.planet_types VALUES (4, 'hot_jupiter', false);
INSERT INTO public.planet_types VALUES (5, 'ice_giant', false);
INSERT INTO public.planet_types VALUES (6, 'dwarf', true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Known since antiquity; identified as a star in the 16th–17th centuries after the development of heliocentric astronomy', 1, true, 46000);
INSERT INTO public.star VALUES (2, 'Sirius A', 'Known since antiquity; companion Sirius B discovered in 1862', 1, true, 2);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Known since antiquity; first star with directly measured size in 1920', 1, true, 10000);
INSERT INTO public.star VALUES (4, 'PA-99-N2', 'Detected through microlensing surveys of Andromeda in 1999', 2, true, 12000);
INSERT INTO public.star VALUES (5, 'M33 Variable A', 'Discovered in early surveys of variable stars in the Triangulum Galaxy', 3, true, 4000);
INSERT INTO public.star VALUES (6, 'R136a1', 'Identified in 1985 as one of the most massive stars known', 6, true, 200);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: planet_types_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_types_type_id_seq', 6, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet_types planet_types_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_name_key UNIQUE (name);


--
-- Name: planet_types planet_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_pkey PRIMARY KEY (planet_types_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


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
-- Name: planet planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_type_id_fkey FOREIGN KEY (planet_types_id) REFERENCES public.planet_types(planet_types_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

