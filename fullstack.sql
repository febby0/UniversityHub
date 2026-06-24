-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 14 Jan 2026 pada 15.17
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fullstack`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `akun`
--

CREATE TABLE `akun` (
  `username` varchar(20) NOT NULL,
  `password` varchar(100) DEFAULT NULL,
  `nrp_mahasiswa` char(9) DEFAULT NULL,
  `npk_dosen` char(6) DEFAULT NULL,
  `isadmin` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data untuk tabel `akun`
--

INSERT INTO `akun` (`username`, `password`, `nrp_mahasiswa`, `npk_dosen`, `isadmin`) VALUES
('admin', '$2y$10$z1S6hcQVWP8KlyFLcJ3qne354zUcDAUR5VO6JhBjKeTuU3qnzB8Ba', NULL, NULL, 1),
('darren123', '$2y$10$AaZp4GI365fRU5ja5cmCrunspbI1tCKBxwAFlCJjfKio.wcXnBn9y', '160423233', NULL, 0),
('evan123', '$2y$10$WvV7zwqk1n1R3AFBknz.JucUDkfwMyk1Mpf1LFFtOFDHQNGLnSONC', '160423033', NULL, 0),
('feby123', '$2y$10$/eI3LeVZqsUlFJDlvlsJsuDVASDs1Mg7E4AQJbWPYu1M7KK6qepJO', '160423058', NULL, 0),
('felix123', '$2y$10$YZLHKCnEuiHIXASCS7nV0emdJsmYwxHexE3A3Wo.s.gktQJCE910e', NULL, '217023', 0),
('hendra123', '$2y$10$v5sew2oicBq4gsZl.M3s7O2oLvmhZa9n.vOlZAQm1PyWLGA5tC5Kq', NULL, '210034', 0),
('heru123', '$2y$10$K9sMwcvtMK6WguVSkIwpzuO3CczycIG/9Bb3N.atmwGygvjJU6QZ6', NULL, '192014', 0),
('jessica123', '$2y$10$Iv4u46E3wgI0fZ3/3fGv5uW/tgUdny4HDwgCKV/QQERfQg8dFDxre', '130323075', NULL, 0),
('joko123', '$2y$10$0yihYeHxKZQcubPfzPbsEumyQDNfcmAy9y8W2vd8YfZUR3noK3iUG', NULL, '198032', 0),
('joshua123', '$2y$10$mD3BkIV8GSLGQaCEQxi15ONjUO66LySYPf6UwEkWMt9cLVJxAAVIa', '160423034', NULL, 0),
('kevin123', '$2y$10$wZ6YFxnJSFMq/6WVwGXvGuogq8agMHSZX/pnQaHIewwBo/MgQkxPu', '160423020', NULL, 0),
('marco123', '$2y$10$sNT2c98HOpMMz5SCRhznbOXrERLfVIcwnizdCXlUdIbQNOmJN.EQC', NULL, '223037', 0),
('monica123', '$2y$10$JZy5WEA/SyqZp.LEdxmBmuP.7f8oo7wyx4w6rZ2KTL1un05FoaH7C', NULL, '204027', 0),
('susana123', '$2y$10$5r7HF4qiN1yQbQcJNCPt/e/rNok1XhEdWRSbEhdVGEaKx4E/1vudC', NULL, '197030', 0),
('tyrza123', '$2y$10$HuGkjOFqGHXwYe47KaCab.ZT1dRxqNJENUiw6YL7OaoEyC3z6b2By', NULL, '210134', 0),
('vivian123', '$2y$10$5OyeqWYtd0pK/E97.gBaleMIy9XoIKbR/7FvojpcqeU.OF0tDB3oO', '160423066', NULL, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `chat`
--

CREATE TABLE `chat` (
  `idchat` int(11) NOT NULL,
  `idthread` int(11) NOT NULL,
  `username_pembuat` varchar(20) NOT NULL,
  `isi` text DEFAULT NULL,
  `tanggal_pembuatan` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data untuk tabel `chat`
--

INSERT INTO `chat` (`idchat`, `idthread`, `username_pembuat`, `isi`, `tanggal_pembuatan`) VALUES
(1, 1, 'heru123', 'Selamat bergabung rekan dosen', '2026-01-15 13:01:00'),
(2, 1, 'susana123', 'Terima kasih', '2026-01-15 13:02:00'),
(3, 1, 'joko123', 'Semoga bermanfaat', '2026-01-15 13:03:00'),
(4, 1, 'marco123', 'Siap diskusi', '2026-01-15 13:04:00'),
(5, 1, 'tyrza123', 'Halo semua', '2026-01-15 13:05:00'),
(6, 1, 'heru123', 'Nanti kita bahas kurikulum', '2026-01-15 13:06:00'),
(7, 1, 'susana123', 'Siap', '2026-01-15 13:07:00'),
(8, 1, 'joko123', 'Menarik', '2026-01-15 13:08:00'),
(9, 2, 'heru123', 'Selamat datang di forum Numerical Methods', '2026-01-14 21:00:00'),
(10, 2, 'feby123', 'Terima kasih pak, semoga membantu belajar', '2026-01-14 21:02:00'),
(11, 2, 'kevin123', 'Apakah akan bahas metode Newton?', '2026-01-14 21:04:00'),
(12, 2, 'felix123', 'Wah menarik itu', '2026-01-14 21:05:00'),
(13, 3, 'feby123', 'Ada referensi buku untuk numerical methods?', '2026-01-14 21:10:00'),
(14, 3, 'heru123', 'Nanti saya share di grup', '2026-01-14 21:12:00'),
(15, 3, 'darren123', 'Siap pak, terima kasih', '2026-01-14 21:13:00'),
(16, 4, 'joshua123', 'Apakah ada tugas minggu ini?', '2026-01-14 21:20:00'),
(17, 4, 'heru123', 'Belum, masih pengenalan dulu', '2026-01-14 21:22:00'),
(18, 4, 'evan123', 'Baik pak', '2026-01-14 21:23:00'),
(19, 4, 'vivian123', 'Siap, terima kasih', '2026-01-14 21:24:00'),
(20, 5, 'tyrza123', 'Selamat datang di grup web programming', '2026-01-14 21:30:00'),
(21, 5, 'felix123', 'Semoga diskusinya aktif', '2026-01-14 21:31:00'),
(22, 5, 'jessica123', 'Akan bahas frontend atau backend dulu?', '2026-01-14 21:33:00'),
(23, 5, 'hendra123', 'Mulai dari frontend dulu', '2026-01-14 21:34:00'),
(24, 6, 'felix123', 'Framework apa yang sering dipakai?', '2026-01-14 21:40:00'),
(25, 6, 'feby123', 'Aku biasa pakai Laravel', '2026-01-14 21:41:00'),
(26, 6, 'joshua123', 'Aku React', '2026-01-14 21:42:00'),
(27, 6, 'vivian123', 'Menarik semua', '2026-01-14 21:43:00'),
(28, 6, 'hendra123', 'Nanti kita kombinasikan', '2026-01-14 21:44:00'),
(29, 7, 'joko123', 'Selamat datang di grup Machine Learning', '2026-01-14 21:50:00'),
(30, 7, 'kevin123', 'Terima kasih pak', '2026-01-14 21:51:00'),
(31, 7, 'evan123', 'Akan banyak praktik kah?', '2026-01-14 21:52:00'),
(32, 7, 'joko123', 'Iya, fokus praktik juga', '2026-01-14 21:53:00'),
(33, 8, 'evan123', 'Dataset akan disediakan atau cari sendiri?', '2026-01-14 22:00:00'),
(34, 8, 'joko123', 'Nanti awal saya sediakan', '2026-01-14 22:01:00'),
(35, 8, 'jessica123', 'Siap pak', '2026-01-14 22:02:00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `dosen`
--

CREATE TABLE `dosen` (
  `npk` char(6) NOT NULL,
  `nama` varchar(45) DEFAULT NULL,
  `foto_extension` varchar(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data untuk tabel `dosen`
--

INSERT INTO `dosen` (`npk`, `nama`, `foto_extension`) VALUES
('192014', 'Heru Arwoko, M.T.', 'jpg'),
('197030', 'Dr. Susana Limanto, M.Si.', 'jpg'),
('198032', 'Dr. Joko Siswantoro', 'jpg'),
('204027', 'Dr. Monica Widiasri', 'jpg'),
('210034', 'Dr. Hendra Dinata', 'jpg'),
('210134', 'Tyrza Adelia, M.Inf.Tech.', 'jpg'),
('217023', 'Felix Handani, M.Kom.', 'jpg'),
('223037', 'Marco Ariano Kristyanto, M.M., M.Kom.', 'jpg');

-- --------------------------------------------------------

--
-- Struktur dari tabel `event`
--

CREATE TABLE `event` (
  `idevent` int(11) NOT NULL,
  `idgrup` int(11) NOT NULL,
  `judul` varchar(45) DEFAULT NULL,
  `judul-slug` varchar(45) DEFAULT NULL,
  `tanggal` datetime DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `jenis` enum('Privat','Publik') DEFAULT NULL,
  `poster_extension` varchar(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data untuk tabel `event`
--

INSERT INTO `event` (`idevent`, `idgrup`, `judul`, `judul-slug`, `tanggal`, `keterangan`, `jenis`, `poster_extension`) VALUES
(1, 1, 'Workshop Pengenalan Metode Numerik', 'Workshop-Pengenalan-Metode-Numerik', '2026-01-20 10:00:00', 'Workshop pengenalan metode numerik untuk mahasiswa, membahas konsep dasar dan contoh kasus.', 'Publik', 'jpg'),
(2, 2, 'Rapat Koordinasi Dosen 2026', 'Rapat-Koordinasi-Dosen-2026', '2026-01-18 13:00:00', 'Rapat internal dosen untuk membahas kurikulum, evaluasi semester, dan rencana kegiatan tahun 2026.', 'Privat', 'jpg'),
(3, 3, 'Mini Bootcamp Web Programming', 'Mini-Bootcamp-Web-Programming', '2026-01-25 10:00:00', 'Bootcamp singkat membahas HTML, CSS, JavaScript, dan backend dasar.', 'Publik', 'jpg'),
(4, 4, 'Seminar Pengantar Machine Learning', 'Seminar-Pengantar-Machine-Learning', '2026-01-22 09:30:00', 'Seminar pengantar machine learning meliputi supervised, unsupervised learning, dan demo sederhana.', 'Publik', 'jpg');

-- --------------------------------------------------------

--
-- Struktur dari tabel `grup`
--

CREATE TABLE `grup` (
  `idgrup` int(11) NOT NULL,
  `username_pembuat` varchar(20) NOT NULL,
  `nama` varchar(45) DEFAULT NULL,
  `deskripsi` varchar(45) DEFAULT NULL,
  `tanggal_pembentukan` datetime DEFAULT NULL,
  `jenis` enum('Privat','Publik') DEFAULT NULL,
  `kode_pendaftaran` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data untuk tabel `grup`
--

INSERT INTO `grup` (`idgrup`, `username_pembuat`, `nama`, `deskripsi`, `tanggal_pembentukan`, `jenis`, `kode_pendaftaran`) VALUES
(1, 'heru123', 'Numerical Methods', 'Forum mata kuliah numerical methods.', '2026-01-14 14:33:56', 'Publik', 'WRLSCB'),
(2, 'heru123', 'Grup Dosen', 'Khusus dosen', '2026-01-14 14:36:06', 'Privat', 'YXNTZZ'),
(3, 'tyrza123', 'Grup Web Programming', 'Diskusi web dev', '2026-01-14 14:54:34', 'Publik', 'MYWBYI'),
(4, 'joko123', 'Machine Learning', 'Grup mata kuliah ML KP A', '2026-01-14 14:57:10', 'Publik', 'VIKQJM');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `nrp` char(9) NOT NULL,
  `nama` varchar(45) DEFAULT NULL,
  `gender` enum('Pria','Wanita') DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `angkatan` year(4) DEFAULT NULL,
  `foto_extention` varchar(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data untuk tabel `mahasiswa`
--

INSERT INTO `mahasiswa` (`nrp`, `nama`, `gender`, `tanggal_lahir`, `angkatan`, `foto_extention`) VALUES
('130323075', 'Jessica Tanujaya Sutanto', 'Wanita', '2005-03-31', '2023', 'jpg'),
('160423020', 'Kevin Nathaniel Sutopo', 'Pria', '2025-10-22', '2023', 'jpg'),
('160423033', 'Evan Daniel Tandiawan', 'Pria', '2025-10-07', '2023', 'jpg'),
('160423034', 'Joshua Nehemia Subagyo', 'Pria', '2004-02-24', '2023', 'jpg'),
('160423058', 'Feby Soenarto', 'Wanita', '2005-03-31', '2023', 'jpg'),
('160423066', 'Vivian Sisca Maria', 'Wanita', '2004-11-01', '2023', 'jpg'),
('160423233', 'Darren Stanford Saputra', 'Pria', '2025-10-01', '2023', 'jpg');

-- --------------------------------------------------------

--
-- Struktur dari tabel `member_grup`
--

CREATE TABLE `member_grup` (
  `idgrup` int(11) NOT NULL,
  `username` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data untuk tabel `member_grup`
--

INSERT INTO `member_grup` (`idgrup`, `username`) VALUES
(1, 'darren123'),
(1, 'evan123'),
(1, 'feby123'),
(1, 'felix123'),
(1, 'heru123'),
(1, 'joshua123'),
(1, 'kevin123'),
(1, 'vivian123'),
(2, 'felix123'),
(2, 'hendra123'),
(2, 'heru123'),
(2, 'joko123'),
(2, 'marco123'),
(2, 'monica123'),
(2, 'susana123'),
(2, 'tyrza123'),
(3, 'darren123'),
(3, 'feby123'),
(3, 'felix123'),
(3, 'hendra123'),
(3, 'jessica123'),
(3, 'joshua123'),
(3, 'tyrza123'),
(3, 'vivian123'),
(4, 'evan123'),
(4, 'jessica123'),
(4, 'joko123'),
(4, 'kevin123');

-- --------------------------------------------------------

--
-- Struktur dari tabel `thread`
--

CREATE TABLE `thread` (
  `idthread` int(11) NOT NULL,
  `username_pembuat` varchar(20) NOT NULL,
  `idgrup` int(11) NOT NULL,
  `tanggal_pembuatan` datetime DEFAULT NULL,
  `status` enum('Open','Close') DEFAULT 'Open'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data untuk tabel `thread`
--

INSERT INTO `thread` (`idthread`, `username_pembuat`, `idgrup`, `tanggal_pembuatan`, `status`) VALUES
(1, 'heru123', 2, '2026-01-14 20:37:26', 'Open'),
(2, 'heru123', 1, '2026-01-14 20:43:44', 'Open'),
(3, 'feby123', 1, '2026-01-14 20:45:18', 'Close'),
(4, 'joshua123', 1, '2026-01-14 20:49:36', 'Close'),
(5, 'tyrza123', 3, '2026-01-14 20:55:26', 'Open'),
(6, 'felix123', 3, '2026-01-14 20:55:56', 'Open'),
(7, 'joko123', 4, '2026-01-14 20:57:43', 'Open'),
(8, 'evan123', 4, '2026-01-14 20:58:23', 'Close');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `akun`
--
ALTER TABLE `akun`
  ADD PRIMARY KEY (`username`),
  ADD KEY `fk_akun_mahasiswa_idx` (`nrp_mahasiswa`),
  ADD KEY `fk_akun_dosen1_idx` (`npk_dosen`);

--
-- Indeks untuk tabel `chat`
--
ALTER TABLE `chat`
  ADD PRIMARY KEY (`idchat`),
  ADD KEY `fk_chat_thread1_idx` (`idthread`),
  ADD KEY `fk_chat_akun1_idx` (`username_pembuat`);

--
-- Indeks untuk tabel `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`npk`);

--
-- Indeks untuk tabel `event`
--
ALTER TABLE `event`
  ADD PRIMARY KEY (`idevent`),
  ADD KEY `fk_event_grup1_idx` (`idgrup`);

--
-- Indeks untuk tabel `grup`
--
ALTER TABLE `grup`
  ADD PRIMARY KEY (`idgrup`),
  ADD KEY `fk_grup_akun1_idx` (`username_pembuat`);

--
-- Indeks untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`nrp`);

--
-- Indeks untuk tabel `member_grup`
--
ALTER TABLE `member_grup`
  ADD PRIMARY KEY (`idgrup`,`username`),
  ADD KEY `fk_grup_has_akun_akun1_idx` (`username`),
  ADD KEY `fk_grup_has_akun_grup1_idx` (`idgrup`);

--
-- Indeks untuk tabel `thread`
--
ALTER TABLE `thread`
  ADD PRIMARY KEY (`idthread`),
  ADD KEY `fk_thread_akun1_idx` (`username_pembuat`),
  ADD KEY `fk_thread_grup1_idx` (`idgrup`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `chat`
--
ALTER TABLE `chat`
  MODIFY `idchat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT untuk tabel `event`
--
ALTER TABLE `event`
  MODIFY `idevent` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `grup`
--
ALTER TABLE `grup`
  MODIFY `idgrup` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `thread`
--
ALTER TABLE `thread`
  MODIFY `idthread` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `akun`
--
ALTER TABLE `akun`
  ADD CONSTRAINT `fk_akun_dosen1` FOREIGN KEY (`npk_dosen`) REFERENCES `dosen` (`npk`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_akun_mahasiswa` FOREIGN KEY (`nrp_mahasiswa`) REFERENCES `mahasiswa` (`nrp`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `chat`
--
ALTER TABLE `chat`
  ADD CONSTRAINT `fk_chat_akun1` FOREIGN KEY (`username_pembuat`) REFERENCES `akun` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_chat_thread1` FOREIGN KEY (`idthread`) REFERENCES `thread` (`idthread`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `event`
--
ALTER TABLE `event`
  ADD CONSTRAINT `fk_event_grup1` FOREIGN KEY (`idgrup`) REFERENCES `grup` (`idgrup`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `grup`
--
ALTER TABLE `grup`
  ADD CONSTRAINT `fk_grup_akun1` FOREIGN KEY (`username_pembuat`) REFERENCES `akun` (`username`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `member_grup`
--
ALTER TABLE `member_grup`
  ADD CONSTRAINT `fk_grup_has_akun_akun1` FOREIGN KEY (`username`) REFERENCES `akun` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_grup_has_akun_grup1` FOREIGN KEY (`idgrup`) REFERENCES `grup` (`idgrup`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `thread`
--
ALTER TABLE `thread`
  ADD CONSTRAINT `fk_thread_akun1` FOREIGN KEY (`username_pembuat`) REFERENCES `akun` (`username`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_thread_grup1` FOREIGN KEY (`idgrup`) REFERENCES `grup` (`idgrup`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
