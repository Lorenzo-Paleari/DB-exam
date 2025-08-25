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
-- Data for Name: guest; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.guest VALUES (1);
INSERT INTO public.guest VALUES (2);
INSERT INTO public.guest VALUES (3);
INSERT INTO public.guest VALUES (4);
INSERT INTO public.guest VALUES (5);


--
-- Data for Name: host; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.host VALUES ('Mario', 'Rossi');
INSERT INTO public.host VALUES ('Luigi', 'Verdi');
INSERT INTO public.host VALUES ('Giovanna', 'Bianchi');
INSERT INTO public.host VALUES ('Paolo', 'Neri');
INSERT INTO public.host VALUES ('Laura', 'Gialli');


--
-- Data for Name: utenteregistrato; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.utenteregistrato VALUES (1, 'Marco', 'password123', '1990-05-15', 'marco@example.com', NULL, 100.00, true, 2000, true, false, 5.50, 600, 20, 'Mario', 'Rossi', '2023-01-10', 100.00);
INSERT INTO public.utenteregistrato VALUES (2, 'Giulia', 'securepass', '1988-10-20', NULL, '5551234567', 50.00, false, 800, false, true, 3.20, 400, 15, 'Luigi', 'Verdi', '2023-02-20', 80.00);
INSERT INTO public.utenteregistrato VALUES (3, 'Andrea', 'topsecret', '1995-03-08', 'andrea@example.com', NULL, 200.00, true, 1500, false, false, 4.80, 700, 25, 'Giovanna', 'Bianchi', '2023-03-05', 150.00);
INSERT INTO public.utenteregistrato VALUES (4, 'Elena', 'p@ssw0rd', '1998-07-25', NULL, '5559876543', 80.00, false, 1200, true, true, 6.10, 550, 18, 'Paolo', 'Neri', '2023-04-15', 120.00);
INSERT INTO public.utenteregistrato VALUES (5, 'Fabio', 'fabulous', '1993-12-12', 'fabio@example.com', NULL, 150.00, true, 1000, true, false, 4.50, 500, 20, 'Laura', 'Gialli', '2023-05-20', 90.00);


--
-- Data for Name: canale; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.canale VALUES (1, 'url_immagine_canale1', 'Canale di gaming', 'trailer_gaming', 'Mario', 'Rossi', false);
INSERT INTO public.canale VALUES (2, 'url_immagine_canale2', 'Canale di cucina', 'trailer_cucina', 'Luigi', 'Verdi', false);
INSERT INTO public.canale VALUES (3, 'url_immagine_canale3', 'Canale di viaggi', 'trailer_viaggi', 'Giovanna', 'Bianchi', false);
INSERT INTO public.canale VALUES (4, 'url_immagine_canale4', 'Canale di musica', 'trailer_musica', 'Paolo', 'Neri', false);
INSERT INTO public.canale VALUES (5, 'url_immagine_canale5', 'Canale di fitness', 'trailer_fitness', 'Laura', 'Gialli', false);


--
-- Data for Name: contenutimultimediali; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.contenutimultimediali VALUES ('url_contenuto1', false, 90, 'Gaming', 'Gameplay', 1);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto2', true, 45, 'Cucina', 'Ricetta pasta', 2);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto3', false, 120, 'Viaggi', 'Viaggio in Giappone', 3);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto4', true, 55, 'Musica', 'Concerto acustico', 4);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto5', false, 75, 'Fitness', 'Allenamento completo', 5);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto6', false, 80, 'Gaming', 'Guida strategica', 1);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto7', true, 40, 'Cucina', 'Torta al cioccolato', 2);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto8', false, 130, 'Viaggi', 'Escursione in montagna', 3);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto9', true, 60, 'Musica', 'Concerto rock', 4);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto10', false, 90, 'Fitness', 'Routine di yoga', 5);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto11', false, 75, 'Gaming', 'Recensione videogioco', 1);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto12', true, 50, 'Cucina', 'Pizza fatta in casa', 2);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto13', false, 105, 'Viaggi', 'Tour delle città europee', 3);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto14', true, 55, 'Musica', 'Concerto jazz', 4);
INSERT INTO public.contenutimultimediali VALUES ('url_contenuto15', false, 80, 'Fitness', 'Allenamento HIIT', 5);


--
-- Data for Name: cerca; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.cerca VALUES (1, 'url_contenuto1', 'Gaming', '#videogiochi');
INSERT INTO public.cerca VALUES (2, 'url_contenuto2', 'Cucina', '#foodporn');
INSERT INTO public.cerca VALUES (3, 'url_contenuto3', 'Viaggi', '#travel');
INSERT INTO public.cerca VALUES (4, 'url_contenuto4', 'Musica', '#liveconcert');
INSERT INTO public.cerca VALUES (5, 'url_contenuto5', 'Fitness', '#workout');


--
-- Data for Name: chat; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.chat VALUES (1, 2, 'Ciao Luigi, ho appena guardato la tua ultima live!');
INSERT INTO public.chat VALUES (2, 3, 'Giovanna, mi piacerebbe sapere quali sono i tuoi prossimi viaggi!');
INSERT INTO public.chat VALUES (3, 4, 'Paolo, quando sarà il tuo prossimo concerto?');
INSERT INTO public.chat VALUES (4, 5, 'Laura, hai qualche consiglio per un allenamento rapido?');
INSERT INTO public.chat VALUES (5, 1, 'Mario, aspetto con ansia il prossimo tuo video di gameplay!');


--
-- Data for Name: clip; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.clip VALUES ('url_contenuto6', 100);
INSERT INTO public.clip VALUES ('url_contenuto7', 50);
INSERT INTO public.clip VALUES ('url_contenuto8', 80);
INSERT INTO public.clip VALUES ('url_contenuto9', 120);
INSERT INTO public.clip VALUES ('url_contenuto10', 90);


--
-- Data for Name: commenta; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.commenta VALUES (1, 'url_contenuto1', 'Bellissimo gameplay!');
INSERT INTO public.commenta VALUES (2, 'url_contenuto2', 'Questa ricetta è fantastica!');
INSERT INTO public.commenta VALUES (3, 'url_contenuto3', 'Che viaggio incredibile!');
INSERT INTO public.commenta VALUES (4, 'url_contenuto4', 'La musica è meravigliosa!');
INSERT INTO public.commenta VALUES (5, 'url_contenuto5', 'Allenamento super efficace!');


--
-- Data for Name: live; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.live VALUES ('url_contenuto1', 200, '#gaminglive', true, ':)', 1, '2024-02-19');
INSERT INTO public.live VALUES ('url_contenuto2', 150, '#cookinglive', true, ':chef:', 2, '2024-02-20');
INSERT INTO public.live VALUES ('url_contenuto3', 180, '#travelvibes', true, ':airplane:', 3, '2024-02-21');
INSERT INTO public.live VALUES ('url_contenuto4', 220, '#musiclive', true, ':musical_note:', 4, '2024-02-22');
INSERT INTO public.live VALUES ('url_contenuto5', 250, '#fitnesslive', true, ':weight_lifter:', 5, '2024-02-23');


--
-- Data for Name: donazione; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.donazione VALUES (1, 'url_contenuto1', 10, 1);
INSERT INTO public.donazione VALUES (2, 'url_contenuto2', 5, 1);
INSERT INTO public.donazione VALUES (3, 'url_contenuto3', 20, 1);
INSERT INTO public.donazione VALUES (4, 'url_contenuto4', 15, 1);
INSERT INTO public.donazione VALUES (5, 'url_contenuto5', 25, 1);


--
-- Data for Name: follow; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.follow VALUES (1, 2, true);
INSERT INTO public.follow VALUES (2, 3, true);
INSERT INTO public.follow VALUES (3, 4, true);
INSERT INTO public.follow VALUES (4, 5, true);
INSERT INTO public.follow VALUES (5, 1, true);


--
-- Data for Name: social; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.social VALUES ('Instagram', 1, 'https://www.instagram.com/canale_gaming');
INSERT INTO public.social VALUES ('Facebook', 2, 'https://www.facebook.com/canale_cucina');
INSERT INTO public.social VALUES ('Twitter', 3, 'https://twitter.com/canale_viaggi');
INSERT INTO public.social VALUES ('Instagram', 4, 'https://www.instagram.com/canale_musica');
INSERT INTO public.social VALUES ('TikTok', 5, 'https://www.tiktok.com/@canale_fitness');


--
-- Data for Name: video; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.video VALUES ('url_contenuto11', 500);
INSERT INTO public.video VALUES ('url_contenuto12', 300);
INSERT INTO public.video VALUES ('url_contenuto13', 700);
INSERT INTO public.video VALUES ('url_contenuto14', 450);
INSERT INTO public.video VALUES ('url_contenuto15', 600);
INSERT INTO public.video VALUES ('url_contenuto8', 700);


--
-- Data for Name: visualizza; Type: TABLE DATA; Schema: public; Owner: admin
--

INSERT INTO public.visualizza VALUES (1, 'url_contenuto1', 9);
INSERT INTO public.visualizza VALUES (2, 'url_contenuto2', 8);
INSERT INTO public.visualizza VALUES (3, 'url_contenuto3', 10);
INSERT INTO public.visualizza VALUES (4, 'url_contenuto4', 9);
INSERT INTO public.visualizza VALUES (5, 'url_contenuto5', 8);


--
-- Name: guest_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.guest_id_seq', 1, false);


--
-- PostgreSQL database dump complete
--

