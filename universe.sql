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
    name character varying(40) NOT NULL,
    first_observation date NOT NULL,
    light_years numeric,
    observable_genre text
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(40) NOT NULL,
    lapse_in_hours integer,
    estimated_temperature_per_k numeric,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    mightly_liveable boolean,
    mightly_reachable boolean,
    estimated_temperature_k numeric,
    estimated_constant_g numeric,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: solar_system; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.solar_system (
    star_id integer,
    name character varying(40) NOT NULL,
    solar_system_id integer NOT NULL,
    estimated_destruction integer
);


ALTER TABLE public.solar_system OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(40) NOT NULL,
    first_observation date NOT NULL,
    type text,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1524, 'Ijzal923', '1949-03-27', 124, NULL);
INSERT INTO public.galaxy VALUES (1525, 'Ijzal924', '1949-03-28', 126, NULL);
INSERT INTO public.galaxy VALUES (1522, 'Ijzal922', '1949-03-25', 120, NULL);
INSERT INTO public.galaxy VALUES (1521, 'Ijal922', '1949-03-25', 120, NULL);
INSERT INTO public.galaxy VALUES (1557, 'Ijal9171', '1949-03-25', 124, NULL);
INSERT INTO public.galaxy VALUES (1, 'aks', '1921-09-07', 13, NULL);
INSERT INTO public.galaxy VALUES (2, 'azs', '1921-09-07', 14, NULL);
INSERT INTO public.galaxy VALUES (3, 'as', '1921-09-07', 13, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'asasf', 3, NULL, 1);
INSERT INTO public.moon VALUES (2, 'asafsf', 2, NULL, 1);
INSERT INTO public.moon VALUES (3, 'asf', 3, NULL, 1);
INSERT INTO public.moon VALUES (4, 'aacasf', 91, NULL, 2);
INSERT INTO public.moon VALUES (5, 'asf42f', 3, NULL, 2);
INSERT INTO public.moon VALUES (6, 'La_lun_A', 17, NULL, 1);
INSERT INTO public.moon VALUES (7, 'Safarif', 91, NULL, 5);
INSERT INTO public.moon VALUES (8, 'as124f', 3, NULL, 2);
INSERT INTO public.moon VALUES (9, 'avaAsf', 91, NULL, 2);
INSERT INTO public.moon VALUES (10, 'asfasf', 4, NULL, 4);
INSERT INTO public.moon VALUES (11, 'La_lun_a', 15, NULL, 1);
INSERT INTO public.moon VALUES (12, 'Safari', 61, NULL, 5);
INSERT INTO public.moon VALUES (13, 'afgbnf', 327, NULL, 9);
INSERT INTO public.moon VALUES (14, 'sf', 91, NULL, 2);
INSERT INTO public.moon VALUES (15, 'ak', 97, NULL, 4);
INSERT INTO public.moon VALUES (16, 'Kermit', 15, NULL, 7);
INSERT INTO public.moon VALUES (17, 'So_faurther', 178, NULL, 9);
INSERT INTO public.moon VALUES (183, 'yyynf', 97, NULL, 11);
INSERT INTO public.moon VALUES (19, 'sfdaz', 91, NULL, 6);
INSERT INTO public.moon VALUES (20, 'axazk', 97, NULL, 4);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, '3il', true, true, 290, NULL, 1);
INSERT INTO public.planet VALUES (2, '3i2l', true, true, 297, NULL, 1);
INSERT INTO public.planet VALUES (3, '3ivdwl', NULL, true, 200, NULL, 2);
INSERT INTO public.planet VALUES (4, '3eafil', NULL, true, 200, NULL, 3);
INSERT INTO public.planet VALUES (5, '3ral', NULL, true, 20, NULL, 2);
INSERT INTO public.planet VALUES (6, '3ilfa', NULL, true, 206, NULL, 2);
INSERT INTO public.planet VALUES (7, 'z3il', NULL, true, 200, NULL, 3);
INSERT INTO public.planet VALUES (8, '3izzzzzal', NULL, true, 200, NULL, 14);
INSERT INTO public.planet VALUES (9, '3izaxl', NULL, true, NULL, NULL, 2);
INSERT INTO public.planet VALUES (10, 'xaea3il', NULL, true, 200, NULL, 3);
INSERT INTO public.planet VALUES (11, '3davil', false, true, 200, NULL, 2);
INSERT INTO public.planet VALUES (12, '3dasvil', false, true, 200, NULL, 19);


--
-- Data for Name: solar_system; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.solar_system VALUES (1, 'adsv', 1, NULL);
INSERT INTO public.solar_system VALUES (2, 'Rza', 2, NULL);
INSERT INTO public.solar_system VALUES (14, 'masdk', 3, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (14, '0i', '1949-03-27', 'Star-sun', 1524);
INSERT INTO public.star VALUES (18, '0ji', '1949-03-28', 'Star-sun', 1525);
INSERT INTO public.star VALUES (19, 'Wd-09138', '1949-03-30', 'White Dwarf', 1522);
INSERT INTO public.star VALUES (9, 'NS-021', '1949-03-26', 'Neutron_Star', 1521);
INSERT INTO public.star VALUES (31, 'Oi9', '1949-03-26', 'Red Star', 1557);
INSERT INTO public.star VALUES (1, 'Dfv', '1922-07-01', 'Star', 1);
INSERT INTO public.star VALUES (2, 'Dv', '1922-07-01', 'Star', 1);
INSERT INTO public.star VALUES (3, 'Dav', '1922-07-01', 'Star', 2);
INSERT INTO public.star VALUES (4, 'Dfw', '1922-07-01', 'Star', 3);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_observable_genre_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_observable_genre_key UNIQUE (observable_genre);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_estimated_temperature_per_k_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_estimated_temperature_per_k_key UNIQUE (estimated_temperature_per_k);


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
-- Name: planet planet_estimated_constant_g_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_estimated_constant_g_key UNIQUE (estimated_constant_g);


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
-- Name: solar_system solar_system_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_name_key UNIQUE (name);


--
-- Name: solar_system solar_system_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_pkey PRIMARY KEY (solar_system_id);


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
-- Name: solar_system solar_system_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

