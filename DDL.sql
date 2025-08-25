--
-- PostgreSQL database dump
--

-- Dumped from database version 14.10 (Ubuntu 14.10-0ubuntu0.22.04.1)
-- Dumped by pg_dump version 14.10 (Ubuntu 14.10-0ubuntu0.22.04.1)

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

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA public;


ALTER SCHEMA public OWNER TO postgres;

--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: canale; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.canale (
    proprietario integer NOT NULL,
    immagine character varying(255),
    descrizione text,
    trailer character varying(255),
    nomeh character varying(50),
    cognomeh character varying(50),
    bloccato boolean DEFAULT false
);


ALTER TABLE public.canale OWNER TO admin;

--
-- Name: cerca; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.cerca (
    guest integer NOT NULL,
    contenutimultimediali character varying(255) NOT NULL,
    categoria character varying(50),
    hashtag character varying(50)
);


ALTER TABLE public.cerca OWNER TO admin;

--
-- Name: chat; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.chat (
    utente1 integer NOT NULL,
    utente2 integer NOT NULL,
    testo text NOT NULL
);


ALTER TABLE public.chat OWNER TO admin;

--
-- Name: clip; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.clip (
    url character varying(255) NOT NULL,
    visualizzazioni integer DEFAULT 0,
    CONSTRAINT clip_visualizzazioni_check CHECK ((visualizzazioni >= 0))
);


ALTER TABLE public.clip OWNER TO admin;

--
-- Name: commenta; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.commenta (
    utente integer NOT NULL,
    contenuto character varying(255) NOT NULL,
    testo text NOT NULL
);


ALTER TABLE public.commenta OWNER TO admin;

--
-- Name: contenutimultimediali; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.contenutimultimediali (
    url character varying(255) NOT NULL,
    esclusivo boolean DEFAULT false,
    durata integer,
    categoria character varying(50),
    titolo character varying(50),
    streamer integer,
    CONSTRAINT contenutimultimediali_durata_check CHECK ((durata >= 0))
);


ALTER TABLE public.contenutimultimediali OWNER TO admin;

--
-- Name: donazione; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.donazione (
    utente integer NOT NULL,
    live character varying(255) NOT NULL,
    "bit" integer DEFAULT 1,
    numero integer NOT NULL,
    CONSTRAINT donazione_bit_check CHECK (("bit" > 0))
);


ALTER TABLE public.donazione OWNER TO admin;

--
-- Name: follow; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.follow (
    utente integer NOT NULL,
    streamer integer NOT NULL,
    abbonato boolean DEFAULT false
);


ALTER TABLE public.follow OWNER TO admin;

--
-- Name: guest; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.guest (
    id integer NOT NULL
);


ALTER TABLE public.guest OWNER TO admin;

--
-- Name: guest_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.guest_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.guest_id_seq OWNER TO admin;

--
-- Name: guest_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.guest_id_seq OWNED BY public.guest.id;


--
-- Name: host; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.host (
    nome character varying(50) NOT NULL,
    cognome character varying(50) NOT NULL
);


ALTER TABLE public.host OWNER TO admin;

--
-- Name: live; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.live (
    url character varying(255) NOT NULL,
    spettatorimedi integer,
    hashtag character varying(50),
    attiva boolean DEFAULT false,
    emoji character varying(255),
    utente integer,
    data date,
    CONSTRAINT live_spettatorimedi_check CHECK ((spettatorimedi >= 0))
);


ALTER TABLE public.live OWNER TO admin;

--
-- Name: social; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.social (
    nome character varying(50) NOT NULL,
    proprietariocanale integer NOT NULL,
    link character varying(255)
);


ALTER TABLE public.social OWNER TO admin;

--
-- Name: utenteregistrato; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.utenteregistrato (
    id integer NOT NULL,
    nome character varying(50) NOT NULL,
    password character varying(50) NOT NULL,
    datanascita date NOT NULL,
    email character varying(70),
    telefono character varying(10),
    portafoglio numeric(10,2),
    premium boolean DEFAULT false,
    followers integer DEFAULT 0,
    affiliato boolean DEFAULT false,
    fragile boolean DEFAULT false,
    mediaspettatori numeric(10,2) DEFAULT 0,
    minutitrasmessi integer DEFAULT 0,
    liveeffettuate integer DEFAULT 0,
    nomeh character varying(50),
    cognomeh character varying(50),
    data date,
    euro numeric(10,2),
    CONSTRAINT utenteregistrato_check CHECK (((email IS NOT NULL) OR (telefono IS NOT NULL))),
    CONSTRAINT utenteregistrato_datanascita_check CHECK ((datanascita <= CURRENT_DATE)),
    CONSTRAINT utenteregistrato_liveeffettuate_check CHECK ((liveeffettuate >= 0)),
    CONSTRAINT utenteregistrato_mediaspettatori_check CHECK ((mediaspettatori >= (0)::numeric)),
    CONSTRAINT utenteregistrato_minutitrasmessi_check CHECK ((minutitrasmessi >= 0)),
    CONSTRAINT utenteregistrato_portafoglio_check CHECK ((portafoglio >= (0)::numeric))
);


ALTER TABLE public.utenteregistrato OWNER TO admin;

--
-- Name: video; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.video (
    url character varying(255) NOT NULL,
    visualizzazioni integer DEFAULT 0,
    CONSTRAINT video_visualizzazioni_check CHECK ((visualizzazioni >= 0))
);


ALTER TABLE public.video OWNER TO admin;

--
-- Name: visualizza; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.visualizza (
    utente integer NOT NULL,
    contenuto character varying(255) NOT NULL,
    voto integer,
    CONSTRAINT visualizza_voto_check CHECK (((voto >= 1) AND (voto <= 10)))
);


ALTER TABLE public.visualizza OWNER TO admin;

--
-- Name: guest id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.guest ALTER COLUMN id SET DEFAULT nextval('public.guest_id_seq'::regclass);


--
-- Name: canale canale_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.canale
    ADD CONSTRAINT canale_pkey PRIMARY KEY (proprietario);


--
-- Name: cerca cerca_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.cerca
    ADD CONSTRAINT cerca_pkey PRIMARY KEY (guest, contenutimultimediali);


--
-- Name: chat chat_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chat
    ADD CONSTRAINT chat_pkey PRIMARY KEY (utente1, utente2, testo);


--
-- Name: clip clip_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.clip
    ADD CONSTRAINT clip_pkey PRIMARY KEY (url);


--
-- Name: commenta commenta_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.commenta
    ADD CONSTRAINT commenta_pkey PRIMARY KEY (utente, contenuto, testo);


--
-- Name: contenutimultimediali contenutimultimediali_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.contenutimultimediali
    ADD CONSTRAINT contenutimultimediali_pkey PRIMARY KEY (url);


--
-- Name: donazione donazione_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.donazione
    ADD CONSTRAINT donazione_pkey PRIMARY KEY (utente, live, numero);


--
-- Name: follow follow_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.follow
    ADD CONSTRAINT follow_pkey PRIMARY KEY (utente, streamer);


--
-- Name: guest guest_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.guest
    ADD CONSTRAINT guest_pkey PRIMARY KEY (id);


--
-- Name: host host_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.host
    ADD CONSTRAINT host_pkey PRIMARY KEY (nome, cognome);


--
-- Name: live live_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.live
    ADD CONSTRAINT live_pkey PRIMARY KEY (url);


--
-- Name: social social_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.social
    ADD CONSTRAINT social_pkey PRIMARY KEY (nome, proprietariocanale);


--
-- Name: utenteregistrato utenteregistrato_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.utenteregistrato
    ADD CONSTRAINT utenteregistrato_pkey PRIMARY KEY (id);


--
-- Name: video video_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.video
    ADD CONSTRAINT video_pkey PRIMARY KEY (url);


--
-- Name: visualizza visualizza_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.visualizza
    ADD CONSTRAINT visualizza_pkey PRIMARY KEY (utente, contenuto);


--
-- Name: canale canale_nomeh_cognomeh_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.canale
    ADD CONSTRAINT canale_nomeh_cognomeh_fkey FOREIGN KEY (nomeh, cognomeh) REFERENCES public.host(nome, cognome) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: canale canale_proprietario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.canale
    ADD CONSTRAINT canale_proprietario_fkey FOREIGN KEY (proprietario) REFERENCES public.utenteregistrato(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: cerca cerca_contenutimultimediali_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.cerca
    ADD CONSTRAINT cerca_contenutimultimediali_fkey FOREIGN KEY (contenutimultimediali) REFERENCES public.contenutimultimediali(url) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: cerca cerca_guest_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.cerca
    ADD CONSTRAINT cerca_guest_fkey FOREIGN KEY (guest) REFERENCES public.guest(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: chat chat_utente1_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chat
    ADD CONSTRAINT chat_utente1_fkey FOREIGN KEY (utente1) REFERENCES public.utenteregistrato(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: chat chat_utente2_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chat
    ADD CONSTRAINT chat_utente2_fkey FOREIGN KEY (utente2) REFERENCES public.utenteregistrato(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: clip clip_url_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.clip
    ADD CONSTRAINT clip_url_fkey FOREIGN KEY (url) REFERENCES public.contenutimultimediali(url) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: commenta commenta_contenuto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.commenta
    ADD CONSTRAINT commenta_contenuto_fkey FOREIGN KEY (contenuto) REFERENCES public.contenutimultimediali(url) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: commenta commenta_utente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.commenta
    ADD CONSTRAINT commenta_utente_fkey FOREIGN KEY (utente) REFERENCES public.utenteregistrato(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: contenutimultimediali contenutimultimediali_streamer_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.contenutimultimediali
    ADD CONSTRAINT contenutimultimediali_streamer_fkey FOREIGN KEY (streamer) REFERENCES public.canale(proprietario) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: donazione donazione_live_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.donazione
    ADD CONSTRAINT donazione_live_fkey FOREIGN KEY (live) REFERENCES public.live(url) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: donazione donazione_utente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.donazione
    ADD CONSTRAINT donazione_utente_fkey FOREIGN KEY (utente) REFERENCES public.utenteregistrato(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: follow follow_streamer_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.follow
    ADD CONSTRAINT follow_streamer_fkey FOREIGN KEY (streamer) REFERENCES public.canale(proprietario) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: follow follow_utente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.follow
    ADD CONSTRAINT follow_utente_fkey FOREIGN KEY (utente) REFERENCES public.utenteregistrato(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: live live_url_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.live
    ADD CONSTRAINT live_url_fkey FOREIGN KEY (url) REFERENCES public.contenutimultimediali(url) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: live live_utente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.live
    ADD CONSTRAINT live_utente_fkey FOREIGN KEY (utente) REFERENCES public.utenteregistrato(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: social social_proprietariocanale_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.social
    ADD CONSTRAINT social_proprietariocanale_fkey FOREIGN KEY (proprietariocanale) REFERENCES public.canale(proprietario) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: utenteregistrato utenteregistrato_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.utenteregistrato
    ADD CONSTRAINT utenteregistrato_id_fkey FOREIGN KEY (id) REFERENCES public.guest(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: utenteregistrato utenteregistrato_nomeh_cognomeh_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.utenteregistrato
    ADD CONSTRAINT utenteregistrato_nomeh_cognomeh_fkey FOREIGN KEY (nomeh, cognomeh) REFERENCES public.host(nome, cognome) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: video video_url_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.video
    ADD CONSTRAINT video_url_fkey FOREIGN KEY (url) REFERENCES public.contenutimultimediali(url) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: visualizza visualizza_contenuto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.visualizza
    ADD CONSTRAINT visualizza_contenuto_fkey FOREIGN KEY (contenuto) REFERENCES public.contenutimultimediali(url) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: visualizza visualizza_utente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.visualizza
    ADD CONSTRAINT visualizza_utente_fkey FOREIGN KEY (utente) REFERENCES public.utenteregistrato(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

