-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 20 Mar 2026, 19:32:31
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `kutuphanem`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kitaplar`
--

CREATE TABLE `kitaplar` (
  `id` int(11) NOT NULL,
  `kitap_adi` varchar(255) NOT NULL,
  `sayfa_sayisi` int(11) DEFAULT NULL,
  `tur_id` int(11) DEFAULT NULL,
  `yazar_id` int(11) DEFAULT NULL,
  `yayinevi_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `kitaplar`
--

INSERT INTO `kitaplar` (`id`, `kitap_adi`, `sayfa_sayisi`, `tur_id`, `yazar_id`, `yayinevi_id`) VALUES
(1, 'Selvi Boylum Al Yazmalım', 131, 1, 1, 1),
(2, 'Tersine Dünya', 122, 1, 2, 2),
(3, 'İntihar Dükkânı', 133, 1, 3, 3),
(4, 'Post Öykü 2026 Ocak - Şubat Sayısı', 160, 3, 4, 4),
(5, 'Enternasyonal (2. Sayı) 2026 Ocak - Şubat Sayısı', 46, 3, 4, 4),
(6, 'Oblomov', 448, 1, 6, 5),
(7, 'Bebeğimin İlk Deadpool Kitabı', 32, 4, 7, 6);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `turler`
--

CREATE TABLE `turler` (
  `id` int(11) NOT NULL,
  `tur_adi` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `turler`
--

INSERT INTO `turler` (`id`, `tur_adi`) VALUES
(4, 'Çizgi Roman'),
(3, 'Dergi'),
(1, 'Roman');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `yayinevleri`
--

CREATE TABLE `yayinevleri` (
  `id` int(11) NOT NULL,
  `yayinevi_adi` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `yayinevleri`
--

INSERT INTO `yayinevleri` (`id`, `yayinevi_adi`) VALUES
(5, 'Dorlion'),
(2, 'Everest'),
(6, 'JBC'),
(1, 'Ketebe'),
(4, 'Post Öykü'),
(3, 'Sel');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `yazarlar`
--

CREATE TABLE `yazarlar` (
  `id` int(11) NOT NULL,
  `yazar_adi` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `yazarlar`
--

INSERT INTO `yazarlar` (`id`, `yazar_adi`) VALUES
(1, 'Cengiz Aytmatov'),
(6, 'İvan Aleksandroviç Gonçarov'),
(3, 'Jean Teule'),
(7, 'Joe Cooper'),
(2, 'Orhan Kemal'),
(4, 'Post Öykü');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `kitaplar`
--
ALTER TABLE `kitaplar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_tur` (`tur_id`),
  ADD KEY `fk_yazar` (`yazar_id`),
  ADD KEY `fk_yayinevi` (`yayinevi_id`);

--
-- Tablo için indeksler `turler`
--
ALTER TABLE `turler`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tur_adi` (`tur_adi`);

--
-- Tablo için indeksler `yayinevleri`
--
ALTER TABLE `yayinevleri`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `yayinevi_adi` (`yayinevi_adi`);

--
-- Tablo için indeksler `yazarlar`
--
ALTER TABLE `yazarlar`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `yazar_adi` (`yazar_adi`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `kitaplar`
--
ALTER TABLE `kitaplar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Tablo için AUTO_INCREMENT değeri `turler`
--
ALTER TABLE `turler`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `yayinevleri`
--
ALTER TABLE `yayinevleri`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Tablo için AUTO_INCREMENT değeri `yazarlar`
--
ALTER TABLE `yazarlar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `kitaplar`
--
ALTER TABLE `kitaplar`
  ADD CONSTRAINT `fk_tur` FOREIGN KEY (`tur_id`) REFERENCES `turler` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_yayinevi` FOREIGN KEY (`yayinevi_id`) REFERENCES `yayinevleri` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_yazar` FOREIGN KEY (`yazar_id`) REFERENCES `yazarlar` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
