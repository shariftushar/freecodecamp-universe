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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    diameter_km numeric(8,2),
    is_potentially_hazardous boolean NOT NULL,
    is_tracked boolean,
    orbital_period_years integer,
    distance_from_sun_mkm integer
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    age_in_billions_years numeric(5,2),
    is_spiral boolean NOT NULL,
    has_black_hole boolean,
    distance_from_earth_mly integer,
    number_of_stars integer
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    description text,
    diameter_km numeric(8,2),
    is_spherical boolean NOT NULL,
    has_atmosphere boolean,
    distance_to_planet_km integer,
    orbital_period_days integer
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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    description text,
    radius_km numeric(10,2),
    has_life boolean NOT NULL,
    is_gas_giant boolean,
    orbital_period_days integer,
    number_of_moons integer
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    description text,
    mass_sun_units numeric(6,2),
    is_visible boolean NOT NULL,
    is_variable boolean,
    temperature_k integer,
    age_millions_years integer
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'Largest asteroid', 946.00, false, true, 5, 413);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'Brightest asteroid', 525.40, false, true, 4, 353);
INSERT INTO public.asteroid VALUES (3, 'Apophis', 'Near-Earth asteroid', 0.37, true, true, 1, 168);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 13.61, true, true, 0, 100000000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest spiral galaxy to Milky Way', 10.01, true, true, 3, 1000000000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Third largest in Local Group', 12.00, true, false, 3, 40000000);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Giant elliptical galaxy', 13.28, false, true, 54, 1000000000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool Galaxy', 'Famous for its spiral structure', 10.30, true, true, 23, 100000000);
INSERT INTO public.galaxy VALUES (6, 'Sombrero Galaxy', 'Has a bright nucleus and large central bulge', 13.25, true, true, 29, 100000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Earth''s only natural satellite', 3474.80, true, false, 384400, 27);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'Larger moon of Mars', 22.40, false, false, 9376, 0);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'Smaller moon of Mars', 12.40, false, false, 23460, 1);
INSERT INTO public.moon VALUES (4, 'Io', 5, 'Most volcanically active body', 3643.20, true, false, 421800, 2);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'Has subsurface ocean', 3121.60, true, false, 671100, 4);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'Largest moon in solar system', 5262.40, true, false, 1070400, 7);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'Most heavily cratered object', 4820.60, true, false, 1882700, 17);
INSERT INTO public.moon VALUES (8, 'Titan', 6, 'Has thick nitrogen atmosphere', 5149.50, true, true, 1221870, 16);
INSERT INTO public.moon VALUES (9, 'Rhea', 6, 'Second largest moon of Saturn', 1527.60, true, false, 527108, 5);
INSERT INTO public.moon VALUES (10, 'Dione', 6, 'Has bright ice cliffs', 1123.40, true, false, 377400, 3);
INSERT INTO public.moon VALUES (11, 'Tethys', 6, 'Has large impact crater', 1062.20, true, false, 294619, 2);
INSERT INTO public.moon VALUES (12, 'Enceladus', 6, 'Has water geysers', 504.20, true, false, 237948, 1);
INSERT INTO public.moon VALUES (13, 'Mimas', 6, 'Death Star moon', 396.40, true, false, 185539, 1);
INSERT INTO public.moon VALUES (14, 'Titania', 7, 'Largest moon of Uranus', 1577.80, true, false, 435910, 9);
INSERT INTO public.moon VALUES (15, 'Oberon', 7, 'Second largest Uranian moon', 1522.80, true, false, 583520, 13);
INSERT INTO public.moon VALUES (16, 'Umbriel', 7, 'Darkest Uranian moon', 1169.40, true, false, 266300, 4);
INSERT INTO public.moon VALUES (17, 'Ariel', 7, 'Brightest Uranian moon', 1157.80, true, false, 191020, 3);
INSERT INTO public.moon VALUES (18, 'Triton', 8, 'Retrograde orbit', 2706.80, true, true, 354759, 6);
INSERT INTO public.moon VALUES (19, 'Nereid', 8, 'Highly eccentric orbit', 357.00, false, false, 5513400, 360);
INSERT INTO public.moon VALUES (20, 'Proteus', 8, 'Irregularly shaped', 420.00, false, false, 117646, 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Smallest planet in solar system', 2439.70, false, false, 88, 0);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Hottest planet', 6051.80, false, false, 225, 0);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Our home planet', 6371.00, true, false, 365, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Red Planet', 3389.50, false, false, 687, 2);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Largest planet', 69911.00, false, true, 4333, 79);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Famous for rings', 58232.00, false, true, 10759, 82);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice giant', 25362.00, false, true, 30687, 27);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Deep blue color', 24622.00, false, true, 60190, 14);
INSERT INTO public.planet VALUES (9, 'Proxima b', 4, 'Exoplanet in habitable zone', 7100.00, false, false, 11, 0);
INSERT INTO public.planet VALUES (10, 'HD 209458b', 6, 'First planet with atmosphere detected', 71400.00, false, true, 4, 0);
INSERT INTO public.planet VALUES (11, 'Kepler-22b', 5, 'First Kepler planet in habitable zone', 12700.00, false, false, 290, 0);
INSERT INTO public.planet VALUES (12, 'GJ 581g', 4, 'Zarmina''s World', 9800.00, false, false, 37, 0);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'The star at the center of our solar system', 1.00, true, false, 5778, 4600);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 'Brightest star in Earth''s night sky', 2.06, true, false, 9940, 242);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 'Red supergiant in Orion constellation', 11.60, true, true, 3600, 9);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 1, 'Closest star to the Sun', 0.12, false, true, 3042, 4850);
INSERT INTO public.star VALUES (5, 'Polaris', 1, 'North Star', 5.40, true, true, 6015, 70);
INSERT INTO public.star VALUES (6, 'Vega', 1, 'Brightest star in Lyra constellation', 2.14, true, false, 9602, 455);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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

