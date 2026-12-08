-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Gostitelj: 127.0.0.1
-- Čas nastanka: 08. dec 2026 ob 19.32
-- Različica strežnika: 10.11.19-MariaDB
-- Različica PHP: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

CREATE TABLE `izdelki` (
  `id` int(11) NOT NULL,
  `kategorija_id` int(11) NOT NULL,
  `sku` varchar(50) NOT NULL,
  `ime` varchar(180) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `opis` text DEFAULT NULL,
  `cena` decimal(10,2) NOT NULL,
  `ddv_stopnja` decimal(5,2) NOT NULL DEFAULT 22.00,
  `zaloga` int(11) NOT NULL DEFAULT 0,
  `slika` varchar(500) DEFAULT NULL,
  `aktiven` tinyint(1) NOT NULL DEFAULT 1,
  `ustvarjeno` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `izdelki` (`id`, `kategorija_id`, `sku`, `ime`, `slug`, `opis`, `cena`, `ddv_stopnja`, `zaloga`, `slika`, `aktiven`, `ustvarjeno`) VALUES
(1, 3, 'TM-BAL-001', 'Kolenasta gred (balanca) Tomos APN / T15', 'kolenasta-gred-balanca-tomos-apn-t15', 'Ojačana balanca z igličnim ležajem ojnice (12 mm sornik). Primerna za obnovo motorja.', 64.90, 22.00, 5, 'slike/balanca.jpg', 1, '2026-12-07 17:53:52'),
(2, 1, 'TM-PNE-016', 'Pnevmatika 2.50-16 klasični profil', 'pnevmatika-2-50-16-klasicni-profil', 'Kakovostna cestno-terenska pnevmatika dimenzije 2.50-16 za Tomos mopede.', 28.50, 22.00, 14, 'slike/pnevmatika.jpg', 1, '2026-12-07 17:53:52'),
(3, 1, 'TM-ZRA-016', 'Zračnica 2.50-16 ventil TR4', 'zracnica-2-50-16-ventil-tr4', 'Trpežna butilna zračnica 16 col z ravnim kovinskim ventilom.', 7.90, 22.00, 25, 'slike/pnevmatika.jpg', 1, '2026-12-07 17:53:52'),
(4, 4, 'TM-TES-049', 'Komplet tesnil motorja Tomos 49 ccm', 'komplet-tesnil-motorja-tomos-49-ccm', 'Celoten komplet tesnil za blok motorja, cilinder, glavo in izpuh.', 9.50, 22.00, 29, 'slike/tesnila.jpg', 1, '2026-12-07 17:53:52'),
(5, 5, 'TM-ZAV-090', 'Zavorne čeljusti (pakne) 90x18 mm', 'zavorne-celjusti-pakne-90x18-mm', 'Komplet zavornih oblog z vzmetmi za bobnaste zavore Tomos.', 12.90, 22.00, 16, 'slike/zavore.jpg', 1, '2026-12-07 17:53:52'),
(6, 6, 'TM-IZP-006', 'Izpušni lonec kromiran Tomos APN 6', 'izpusni-lonec-kromiran-tomos-apn-6', 'Klasičen kromiran izpuh z dušilcem za Tomos APN 6.', 49.00, 22.00, 5, 'slike/izpuh.jpg', 1, '2026-12-07 17:53:52'),
(7, 4, 'TM-CIL-038', 'Cilinder in bat 38 mm Tomos A3 / APN', 'cilinder-in-bat-38-mm-tomos-a3-apn', 'Litoželezni cilinder premera 38 mm s kompletom bata, obročkov in sornika.', 54.00, 22.00, 9, 'slike/cilinder.jpg', 1, '2026-12-07 17:53:52'),
(8, 6, 'TM-UPL-012', 'Uplinjač (frgazer) Bing 12 tip', 'uplinjač-frgazer-bing-12-tip', 'Klasičen uplinjač za zanesljiv vžig in miren prosti tek.', 34.50, 22.00, 12, 'slike/uplinjach.jpg', 1, '2026-12-07 17:53:52'),
(9, 1, 'GUM-17-275', 'Guma 17\" 2.75', 'guma-17-275', 'Zunanja guma 17 col za Tomos moped.', 24.90, 22.00, 15, 'slike/pnevmatika.jpg', 1, '2026-12-08 16:19:27'),
(10, 1, 'ZRA-17', 'Zračnica 17\"', 'zracnica-17', 'Notranja zračnica 17 palcev.', 6.90, 22.00, 30, 'slike/pnevmatika.jpg', 1, '2026-12-08 16:19:27'),
(11, 3, 'BAL-APN6', 'Balanca APN 6 komplet', 'balanca-apn6', 'Kolenasta gred (balanca) z ležaji za Tomos APN 6.', 89.00, 22.00, 4, 'slike/balanca.jpg', 1, '2026-12-08 16:19:27'),
(12, 3, 'BAL-APN4', 'Balanca APN 4 komplet', 'balanca-apn4', 'Kolenasta gred (balanca) z ležaji za Tomos APN 4.', 84.00, 22.00, 2, 'slike/balanca.jpg', 1, '2026-12-08 16:19:27'),
(13, 4, 'CIL-49-APN', 'Cilinder 49 ccm z batom', 'cilinder-49-apn', 'Komplet cilinder in bat prostornine 49 ccm.', 119.00, 22.00, 2, 'slike/cilinder.jpg', 1, '2026-12-08 16:19:27'),
(14, 4, 'BAT-49', 'Komplet batnih obročkov 49 ccm', 'batni-obrocki-49', 'Nadomestni batni obročki za cilinder 49 ccm.', 8.50, 22.00, 25, 'slike/cilinder.jpg', 1, '2026-12-08 16:19:27'),
(15, 5, 'ZAV-OBL-APN', 'Zavorne obloge', 'zavorne-obloge', 'Zavorne obloge za bobnasto zavoro Tomos.', 9.50, 22.00, 18, 'slike/zavore.jpg', 1, '2026-12-08 16:19:27'),
(16, 5, 'ZAV-VRV', 'Zavorna vrvica', 'zavorna-vrvica', 'Zavorna zajla (vrvica) z nastavki za moped.', 3.90, 22.00, 40, 'slike/zavore.jpg', 1, '2026-12-08 16:19:27'),
(17, 2, 'SVE-B8HS', 'Svečka B8HS', 'svecka-b8hs', 'Vžigalna svečka B8HS za dvotaktne motorje Tomos.', 4.20, 22.00, 50, 'slike/luc.jpg', 1, '2026-12-08 16:19:27'),
(18, 2, 'FIL-ZRAK', 'Zračni filter', 'zracni-filter', 'Zračni filter za uplinjač mopedov Tomos.', 8.90, 22.00, 12, 'slike/uplinjach.jpg', 1, '2026-12-08 16:19:27'),
(19, 7, 'ZAR-6V', 'Žarnica 6 V 35/35 W', 'zarnica-6v-35-35', 'Žarnica za žaromet 6 V 35/35 W.', 3.50, 22.00, 60, 'slike/luc.jpg', 1, '2026-12-08 16:19:27'),
(20, 8, 'VER-415', 'Pogonska veriga', 'pogonska-veriga', 'Pogonska veriga 415 za prenos moči na zadnje kolo.', 14.90, 22.00, 9, 'slike/veriga.jpg', 1, '2026-12-08 16:19:27'),
(21, 4, 'TM_CIL', 'Cilinder38', 'cilinder38-937', NULL, 0.01, 22.00, 0, 'slike/cilinder.jpg', 1, '2026-12-08 17:44:29');

CREATE TABLE `izdelki_modeli` (
  `izdelek_id` int(11) NOT NULL,
  `model_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `izdelki_modeli` (`izdelek_id`, `model_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 2),
(2, 4),
(3, 1),
(3, 2),
(3, 3),
(3, 4),
(4, 1),
(4, 2),
(4, 3),
(4, 4),
(4, 5),
(5, 1),
(5, 2),
(5, 3),
(5, 4),
(5, 5),
(6, 2),
(7, 1),
(7, 2),
(7, 5),
(8, 1),
(8, 2),
(8, 4),
(8, 5),
(9, 1),
(9, 2),
(9, 3),
(9, 4),
(10, 1),
(10, 2),
(10, 3),
(10, 4),
(11, 2),
(12, 1),
(13, 1),
(13, 2),
(14, 1),
(14, 2),
(14, 3),
(14, 4),
(15, 1),
(15, 2),
(16, 1),
(16, 2),
(16, 3),
(16, 4),
(17, 1),
(17, 2),
(17, 3),
(17, 4),
(18, 1),
(18, 2),
(19, 1),
(19, 2),
(19, 3),
(20, 1),
(20, 2),
(21, 1),
(21, 2),
(21, 3),
(21, 4),
(21, 5);


CREATE TABLE `kategorije` (
  `id` int(11) NOT NULL,
  `nadrejena_id` int(11) DEFAULT NULL,
  `ime` varchar(120) NOT NULL,
  `slug` varchar(140) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


INSERT INTO `kategorije` (`id`, `nadrejena_id`, `ime`, `slug`) VALUES
(1, NULL, 'Pnevmatike in zračnice', 'pnevmatike-in-zracnice'),
(2, NULL, 'Motor', 'motor'),
(3, 2, 'Balanca (kolenasta gred)', 'balanca-kolenasta-gred'),
(4, 2, 'Cilindri, bati in tesnila', 'cilindri-bati-in-tesnila'),
(5, NULL, 'Zavore', 'zavore'),
(6, NULL, 'Izpuh in uplinjač', 'izpuh-in-uplinjač'),
(7, NULL, 'Luči in elektrika', 'luci-in-elektrika'),
(8, NULL, 'Prenos in verige', 'prenos-in-verige');


CREATE TABLE `modeli_motorjev` (
  `id` int(11) NOT NULL,
  `ime` varchar(100) NOT NULL,
  `leto_od` int(11) NOT NULL,
  `leto_do` int(11) NOT NULL,
  `prostornina_ccm` smallint(5) UNSIGNED NOT NULL DEFAULT 49,
  `menjalnik` varchar(80) NOT NULL DEFAULT 'Ročni',
  `znacilnost` varchar(255) NOT NULL DEFAULT 'Klasičen Tomos moped.'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


INSERT INTO `modeli_motorjev` (`id`, `ime`, `leto_od`, `leto_do`, `prostornina_ccm`, `menjalnik`, `znacilnost`) VALUES
(1, 'APN 4', 1973, 1982, 49, '4 prestave (ročne)', 'Nepremagljiv delovni moped za vsak teren.'),
(2, 'APN 6', 1981, 2005, 49, '4 prestave (ročne)', 'Izboljšana ergonomija in sodobnejša oblika.'),
(3, 'T15 SLC', 1978, 1988, 49, '5 prestav (nožne)', 'Hitrejši cestni model za mlade motoriste.'),
(4, 'Colibri', 1959, 1995, 49, '2–5 prestav (nožne in ročne)', 'Preprost, trpežen in cenovno dostopen.'),
(5, 'Automatic A3', 1974, 1990, 49, 'Avtomatski 2-stopenjski', 'Mestni moped brez ročnega prestavljanja, idealen za vsakdan.');


CREATE TABLE `narocila` (
  `id` int(11) NOT NULL,
  `uporabnik_id` int(11) DEFAULT NULL,
  `status` enum('novo','placano','poslano','zakljuceno','preklicano') NOT NULL DEFAULT 'novo',
  `prejemnik` varchar(160) NOT NULL,
  `email` varchar(190) DEFAULT NULL,
  `telefon` varchar(30) DEFAULT NULL,
  `ulica` varchar(180) NOT NULL,
  `posta` varchar(20) NOT NULL,
  `kraj` varchar(100) NOT NULL,
  `drzava` varchar(10) NOT NULL DEFAULT 'SI',
  `dostava` decimal(10,2) NOT NULL DEFAULT 4.90,
  `skupaj` decimal(10,2) NOT NULL,
  `opomba` text DEFAULT NULL,
  `ustvarjeno` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


INSERT INTO `narocila` (`id`, `uporabnik_id`, `status`, `prejemnik`, `email`, `telefon`, `ulica`, `posta`, `kraj`, `drzava`, `dostava`, `skupaj`, `opomba`, `ustvarjeno`) VALUES
(1, NULL, 'placano', 'Luka Novak', 'luka.novak@email.si', '031 555 666', 'Celovška cesta 85', '1000', 'Ljubljana', 'SI', 0.00, 93.40, 'Dostava po 15. uri', '2026-12-07 17:53:52'),
(2, 3, 'poslano', 'Vid Perpar', 'perparvid@gmail.com', '069 628 754', 'Radohova vas 25b', '1296', 'Šentvid pri Stični', 'SI', 4.90, 14.40, NULL, '2026-12-08 15:10:10'),
(3, NULL, 'placano', 'vid per', NULL, NULL, 'rad', '1296', 'sen', 'SI', 0.00, 109.80, NULL, '2026-12-08 17:37:51'),
(4, 3, 'preklicano', 'Vid Perpar', NULL, NULL, 'Radohova vas 25b', '1296', 'Šentvid pri Stični', 'SI', 4.90, 4.91, NULL, '2026-12-08 17:45:04'),
(5, NULL, 'novo', 'anze', NULL, NULL, 'test', '1111', 'sen', 'SI', 0.00, 79.80, NULL, '2026-12-08 17:57:56');


CREATE TABLE `naslovi` (
  `id` int(11) NOT NULL,
  `uporabnik_id` int(11) NOT NULL,
  `ulica` varchar(180) NOT NULL,
  `posta` varchar(20) NOT NULL,
  `kraj` varchar(100) NOT NULL,
  `drzava` varchar(10) NOT NULL DEFAULT 'SI'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


INSERT INTO `naslovi` (`id`, `uporabnik_id`, `ulica`, `posta`, `kraj`, `drzava`) VALUES
(3, 3, 'Radohova vas 25b', '1296', 'Šentvid pri Stični', 'SI');



CREATE TABLE `postavke_narocila` (
  `id` int(11) NOT NULL,
  `narocilo_id` int(11) NOT NULL,
  `izdelek_id` int(11) DEFAULT NULL,
  `ime_izdelka` varchar(180) NOT NULL,
  `cena` decimal(10,2) NOT NULL,
  `kolicina` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;



INSERT INTO `postavke_narocila` (`id`, `narocilo_id`, `izdelek_id`, `ime_izdelka`, `cena`, `kolicina`) VALUES
(1, 1, 1, 'Kolenasta gred (balanca) Tomos APN / T15', 64.90, 1),
(2, 1, 2, 'Pnevmatika 2.50-16 klasični profil', 28.50, 1),
(3, 2, 4, 'Komplet tesnil motorja Tomos 49 ccm', 9.50, 1),
(4, 3, 5, 'Zavorne čeljusti (pakne) 90x18 mm', 12.90, 2),
(5, 3, 12, 'Balanca APN 4 komplet', 84.00, 1),
(6, 4, 21, 'Cilinder38', 0.01, 1),
(7, 5, 20, 'Pogonska veriga', 14.90, 1),
(8, 5, 1, 'Kolenasta gred (balanca) Tomos APN / T15', 64.90, 1);


CREATE TABLE `uporabniki` (
  `id` int(11) NOT NULL,
  `email` varchar(160) NOT NULL,
  `geslo_hash` varchar(255) NOT NULL,
  `ime` varchar(100) NOT NULL,
  `priimek` varchar(100) NOT NULL,
  `telefon` varchar(40) DEFAULT NULL,
  `je_admin` tinyint(1) NOT NULL DEFAULT 0,
  `ustvarjen` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


INSERT INTO `uporabniki` (`id`, `email`, `geslo_hash`, `ime`, `priimek`, `telefon`, `je_admin`, `ustvarjen`) VALUES
(3, 'perparvid@gmail.com', '$2y$12$eKviFwJPnQEOi4/qzvE8iOJba56RiO3HceJ3do.I/l51GKquV36V6', 'Vid', 'Perpar', '069 628 754', 1, '2026-12-08 15:00:21');


ALTER TABLE `izdelki`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `fk_izd_kat` (`kategorija_id`);


ALTER TABLE `izdelki_modeli`
  ADD PRIMARY KEY (`izdelek_id`,`model_id`),
  ADD KEY `fk_im_mod` (`model_id`);


ALTER TABLE `kategorije`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `fk_kat_nadrejena` (`nadrejena_id`);


ALTER TABLE `modeli_motorjev`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ime` (`ime`);


ALTER TABLE `narocila`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_nar_upo` (`uporabnik_id`);


ALTER TABLE `naslovi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_nas_upo` (`uporabnik_id`);


ALTER TABLE `postavke_narocila`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pos_nar` (`narocilo_id`),
  ADD KEY `fk_pos_izd` (`izdelek_id`);


ALTER TABLE `uporabniki`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);


ALTER TABLE `izdelki`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;


ALTER TABLE `kategorije`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;


ALTER TABLE `modeli_motorjev`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;


ALTER TABLE `narocila`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;


ALTER TABLE `naslovi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;


ALTER TABLE `postavke_narocila`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;


ALTER TABLE `uporabniki`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;


ALTER TABLE `izdelki`
  ADD CONSTRAINT `fk_izd_kat` FOREIGN KEY (`kategorija_id`) REFERENCES `kategorije` (`id`);


ALTER TABLE `izdelki_modeli`
  ADD CONSTRAINT `fk_im_izd` FOREIGN KEY (`izdelek_id`) REFERENCES `izdelki` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_im_mod` FOREIGN KEY (`model_id`) REFERENCES `modeli_motorjev` (`id`) ON DELETE CASCADE;


ALTER TABLE `kategorije`
  ADD CONSTRAINT `fk_kat_nadrejena` FOREIGN KEY (`nadrejena_id`) REFERENCES `kategorije` (`id`) ON DELETE SET NULL;


ALTER TABLE `narocila`
  ADD CONSTRAINT `fk_nar_upo` FOREIGN KEY (`uporabnik_id`) REFERENCES `uporabniki` (`id`) ON DELETE SET NULL;


ALTER TABLE `naslovi`
  ADD CONSTRAINT `fk_nas_upo` FOREIGN KEY (`uporabnik_id`) REFERENCES `uporabniki` (`id`) ON DELETE CASCADE;


ALTER TABLE `postavke_narocila`
  ADD CONSTRAINT `fk_pos_izd` FOREIGN KEY (`izdelek_id`) REFERENCES `izdelki` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pos_nar` FOREIGN KEY (`narocilo_id`) REFERENCES `narocila` (`id`) ON DELETE CASCADE;
COMMIT;


