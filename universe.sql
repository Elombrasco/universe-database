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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    orbital_period_years numeric(10,2) NOT NULL,
    is_periodic boolean NOT NULL,
    discovered_by text NOT NULL
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    distance_from_earth numeric(12,0) NOT NULL,
    galaxy_type text NOT NULL,
    has_life boolean NOT NULL,
    size_in_lightyears integer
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
    tides boolean NOT NULL,
    one_fact text NOT NULL,
    planet_id integer NOT NULL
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
    name character varying(50) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    description text NOT NULL,
    has_life boolean NOT NULL,
    star_id integer NOT NULL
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
    name character varying(50) NOT NULL,
    color character varying(30) NOT NULL,
    age_in_billions_of_years numeric(4,1) NOT NULL,
    is_spherical boolean NOT NULL,
    galaxy_id integer NOT NULL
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 75.30, true, 'Edmond Halley');
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 2533.00, false, 'Alan Hale & Thomas Bopp');
INSERT INTO public.comet VALUES (3, 'Encke', 3.30, true, 'Johann Encke');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 0, 'Barred Spiral', true, 100000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 2537000, 'Spiral', false, 220000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 3000000, 'Spiral', false, 60000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 30900000, 'Elliptical', false, 50000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 23000000, 'Spiral', false, 76000);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 13000000, 'Lenticular', false, 60000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', true, 'Earth’s only natural satellite', 1);
INSERT INTO public.moon VALUES (2, 'Phobos', false, 'Orbit decaying fast', 2);
INSERT INTO public.moon VALUES (3, 'Deimos', false, 'Small and smooth', 2);
INSERT INTO public.moon VALUES (4, 'Io', true, 'Most volcanic body', 5);
INSERT INTO public.moon VALUES (5, 'Europa', true, 'Subsurface ocean', 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', false, 'Largest moon', 5);
INSERT INTO public.moon VALUES (7, 'Callisto', false, 'Heavily cratered', 5);
INSERT INTO public.moon VALUES (8, 'Titan', true, 'Thick atmosphere', 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', true, 'Water geysers', 6);
INSERT INTO public.moon VALUES (10, 'Mimas', false, 'Looks like Death Star', 6);
INSERT INTO public.moon VALUES (11, 'Tethys', false, 'Icy surface', 6);
INSERT INTO public.moon VALUES (12, 'Rhea', false, 'Second-largest Saturn moon', 6);
INSERT INTO public.moon VALUES (13, 'Iapetus', false, 'Two-tone color', 6);
INSERT INTO public.moon VALUES (14, 'Miranda', false, 'Bizarre geology', 7);
INSERT INTO public.moon VALUES (15, 'Ariel', false, 'Brightest Uranian moon', 7);
INSERT INTO public.moon VALUES (16, 'Umbriel', false, 'Dark surface', 7);
INSERT INTO public.moon VALUES (17, 'Titania', false, 'Largest Uranian moon', 7);
INSERT INTO public.moon VALUES (18, 'Oberon', false, 'Heavily cratered', 7);
INSERT INTO public.moon VALUES (19, 'Triton', true, 'Retrograde orbit', 8);
INSERT INTO public.moon VALUES (20, 'Nereid', false, 'Highly eccentric orbit', 8);
INSERT INTO public.moon VALUES (21, 'Proteus', false, 'Irregular shape', 8);
INSERT INTO public.moon VALUES (22, 'Kepler-22b I', false, 'Possible ocean moon', 9);
INSERT INTO public.moon VALUES (23, 'Kepler-22b II', false, 'Second moon', 9);
INSERT INTO public.moon VALUES (24, 'Proxima b I', false, 'Exomoon candidate', 10);
INSERT INTO public.moon VALUES (25, 'TRAPPIST-1e I', false, 'Rocky exomoon', 11);
INSERT INTO public.moon VALUES (26, 'Gliese 581g I', false, 'Unconfirmed moon', 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 4543, 'A rocky planet with abundant surface water and life.', true, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 4500, 'A cold desert world with a thin atmosphere.', false, 1);
INSERT INTO public.planet VALUES (3, 'Venus', 4500, 'A hot, hostile world with dense CO₂ atmosphere.', false, 1);
INSERT INTO public.planet VALUES (4, 'Mercury', 4600, 'A small rocky planet closest to the Sun.', false, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 4600, 'A gas giant with strong magnetic field.', false, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 4500, 'A gas giant with large ring system.', false, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 4500, 'An ice giant tilted dramatically.', false, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 4500, 'A windy ice giant.', false, 1);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 4000, 'A potentially habitable exoplanet.', true, 6);
INSERT INTO public.planet VALUES (10, 'Proxima b', 4800, 'An Earth-sized exoplanet orbiting Proxima Centauri.', false, 2);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1e', 500, 'A rocky exoplanet in the TRAPPIST-1 system.', true, 6);
INSERT INTO public.planet VALUES (12, 'Gliese 581g', 7000, 'A possible habitable zone exoplanet.', true, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Yellow', 4.6, true, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Red', 4.8, true, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 'White', 0.2, true, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'Red', 8.0, false, 1);
INSERT INTO public.star VALUES (5, 'Rigel', 'Blue', 8.0, true, 1);
INSERT INTO public.star VALUES (6, 'TRAPPIST-1', 'Red', 7.6, true, 1);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 26, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

