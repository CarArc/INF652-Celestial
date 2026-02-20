--
-- PostgreSQL database dump
--

\restrict 91xGGnBD5fAgOqGrdRAhjqUdnzwPMfv6yf9QbNVUFDPRaZYcq3mBPaDvhqhaK8H

-- Dumped from database version 15.16
-- Dumped by pg_dump version 15.16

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

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'English_United States.1252';


ALTER DATABASE universe OWNER TO freecodecamp;

\unrestrict 91xGGnBD5fAgOqGrdRAhjqUdnzwPMfv6yf9QbNVUFDPRaZYcq3mBPaDvhqhaK8H
\connect universe
\restrict 91xGGnBD5fAgOqGrdRAhjqUdnzwPMfv6yf9QbNVUFDPRaZYcq3mBPaDvhqhaK8H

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
-- Name: comet; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(255) NOT NULL,
    perihelion_distance numeric,
    period_years integer NOT NULL,
    discovered_year integer NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    notes text
);


ALTER TABLE public.comet OWNER TO postgres;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO postgres;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    mass numeric,
    has_blackhole boolean DEFAULT true NOT NULL,
    discovery_year integer NOT NULL
);


ALTER TABLE public.galaxy OWNER TO postgres;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO postgres;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(255) NOT NULL,
    planet_id integer NOT NULL,
    mass numeric,
    has_atmosphere boolean DEFAULT false NOT NULL,
    discovery_year integer NOT NULL,
    description text
);


ALTER TABLE public.moon OWNER TO postgres;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO postgres;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(255) NOT NULL,
    star_id integer NOT NULL,
    mass numeric,
    radius numeric,
    habitable boolean DEFAULT false NOT NULL,
    moons_count integer NOT NULL,
    discovery_year integer
);


ALTER TABLE public.planet OWNER TO postgres;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO postgres;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(255) NOT NULL,
    galaxy_id integer NOT NULL,
    spectral_type character varying(20) NOT NULL,
    mass numeric,
    is_supernova boolean DEFAULT false NOT NULL,
    discovery_year integer NOT NULL
);


ALTER TABLE public.star OWNER TO postgres;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO postgres;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.comet VALUES (1, 'Halley', 0.586, 75, 1758, true, 'Short-period comet, visible from Earth roughly every 75 years');
INSERT INTO public.comet VALUES (2, 'Encke', 0.34, 3, 1786, true, 'One of the shortest-period comets');
INSERT INTO public.comet VALUES (3, 'Hale-Bopp', 0.914, 2533, 1995, false, 'Bright long-period comet visible in 1997');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 1500000000000, true, 1600);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 1200000000000, true, 964);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 500000000000, false, 1650);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Elliptical', 800000000000, true, 1781);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 1000000000000, true, 1773);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 'Ring', 300000000000, false, 1941);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.moon VALUES (1, 'Luna', 3, 0.0123, false, 1610, 'Earth''s Moon');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 0.000000010659, false, 1877, 'Mars inner moon');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 0.0000000014762, false, 1877, 'Mars outer moon');
INSERT INTO public.moon VALUES (4, 'Io', 5, 0.015, false, 1610, 'Volcanically active');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 0.008, false, 1610, 'Icy crust, subsurface ocean candidate');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 0.025, false, 1610, 'Largest moon in solar system');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 0.018, false, 1610, 'Heavily cratered');
INSERT INTO public.moon VALUES (8, 'Titan', 6, 0.0225, true, 1655, 'Dense atmosphere, lakes of methane');
INSERT INTO public.moon VALUES (9, 'Rhea', 6, 0.000002306, false, 1672, 'Icy surface');
INSERT INTO public.moon VALUES (10, 'Iapetus', 6, 0.000001805, false, 1671, 'Distinct two-tone coloration');
INSERT INTO public.moon VALUES (11, 'Dione', 6, 0.000001095, false, 1684, 'Icy moon');
INSERT INTO public.moon VALUES (12, 'Miranda', 7, 0.000000659, false, 1948, 'Strange geological features');
INSERT INTO public.moon VALUES (13, 'Ariel', 7, 0.00000135, false, 1851, 'Icy terrain');
INSERT INTO public.moon VALUES (14, 'Umbriel', 7, 0.00000126, false, 1851, 'Dark surface');
INSERT INTO public.moon VALUES (15, 'Triton', 8, 0.00359, false, 1846, 'Retrograde orbit');
INSERT INTO public.moon VALUES (16, 'Nereid', 8, 0.00000031, false, 1949, 'Eccentric orbit');
INSERT INTO public.moon VALUES (17, 'Prox b I', 9, 0.000020, false, 2016, 'Candidate moon around Proxima b');
INSERT INTO public.moon VALUES (18, 'Prox c I', 10, 0.000030, false, 2020, 'Candidate moon around Proxima c');
INSERT INTO public.moon VALUES (19, 'AlphaAb I', 11, 0.000010, false, 2025, 'Small moon around AlphaA b');
INSERT INTO public.moon VALUES (20, 'AlphaAc I', 12, 0.0000080, false, 2026, 'Small moon around AlphaA c');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 0.055, 2439.7, false, 0, 1631);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 0.815, 6051.8, false, 0, 1610);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 1.000, 6371.0, true, 1, 0);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 0.107, 3389.5, false, 2, 1610);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 317.8, 69911, false, 4, 1610);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 95.16, 58232, false, 4, 1610);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 14.54, 25362, false, 3, 1781);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 17.15, 24622, false, 2, 1846);
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 1.27, 7000, false, 1, 2016);
INSERT INTO public.planet VALUES (10, 'Proxima c', 2, 7.0, 12000, false, 1, 2020);
INSERT INTO public.planet VALUES (11, 'AlphaA b', 3, 2.5, 9000, false, 1, 2025);
INSERT INTO public.planet VALUES (12, 'AlphaA c', 3, 0.8, 5000, false, 1, 2026);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G2V', 1.0, false, 1610);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M5.5V', 0.122, false, 1915);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 1, 'G2V', 1.1, false, 1839);
INSERT INTO public.star VALUES (4, 'Alpha Centauri B', 1, 'K1V', 0.907, false, 1839);
INSERT INTO public.star VALUES (5, 'Sirius A', 1, 'A1V', 2.02, false, 1862);
INSERT INTO public.star VALUES (6, 'Vega', 2, 'A0V', 2.1, false, 1850);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

\unrestrict 91xGGnBD5fAgOqGrdRAhjqUdnzwPMfv6yf9QbNVUFDPRaZYcq3mBPaDvhqhaK8H

