-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 20 Apr 2026 pada 12.00
-- Versi server: 8.0.30
-- Versi PHP: 8.3.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `perpus_digital`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_admin`
--

CREATE TABLE `tb_admin` (
  `id_admin` int NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `nama_lengkap` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `tb_admin`
--

INSERT INTO `tb_admin` (`id_admin`, `username`, `nama_lengkap`, `password`) VALUES
(1, 'admin', 'Admin1', 'admin123');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_anggota`
--

CREATE TABLE `tb_anggota` (
  `nis` varchar(20) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `kelas` varchar(20) DEFAULT NULL,
  `no_telp` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `tb_anggota`
--

INSERT INTO `tb_anggota` (`nis`, `nama`, `kelas`, `no_telp`) VALUES
('1111', 'ffff', 'XI RPL 2', '32432442'),
('123', 'aa', 'X RPL 2', '111'),
('3523523', 'fasafasfas', 'X TKJ 1', '325636236');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_buku`
--

CREATE TABLE `tb_buku` (
  `id_buku` varchar(10) NOT NULL,
  `judul` varchar(100) DEFAULT NULL,
  `penulis` varchar(100) DEFAULT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `stok` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `tb_buku`
--

INSERT INTO `tb_buku` (`id_buku`, `judul`, `penulis`, `kategori`, `stok`) VALUES
('1111', 'ewfwfe', 'gfsddgss', 'Sejarah', 6),
('123', 'dddd', 'eeefg', 'Sejarah', 23423),
('2', 'Inggris', 'Adalah', 'Pemograman', 10),
('3', 'Sejarah', 'UIt', 'Novel', 9);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_log`
--

CREATE TABLE `tb_log` (
  `id_log` int NOT NULL,
  `waktu` datetime DEFAULT CURRENT_TIMESTAMP,
  `nama_admin` varchar(100) DEFAULT NULL,
  `aksi` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `tb_log`
--

INSERT INTO `tb_log` (`id_log`, `waktu`, `nama_admin`, `aksi`) VALUES
(1, '2026-03-11 19:13:02', 'Admin', 'Menambah Buku: Sejarah'),
(2, '2026-03-11 19:13:14', 'Admin', 'Mengedit Buku ID: 1'),
(3, '2026-03-11 19:13:19', 'Admin', 'Menghapus Buku ID: 1'),
(4, '2026-03-11 19:29:08', 'Admin', 'Menambah Buku: dddd'),
(5, '2026-03-11 19:29:16', 'Admin', 'Mendaftarkan anggota baru NIS: 1111'),
(6, '2026-03-11 19:29:34', 'Admin', 'Menambah Buku: ewfwfe'),
(7, '2026-03-11 19:29:47', 'Admin', 'Mengubah data anggota NIS: 1111'),
(8, '2026-03-11 19:29:58', 'Admin', 'Mendaftarkan anggota baru NIS: 3523523'),
(9, '2026-03-11 19:39:20', 'Admin', 'Mendaftarkan anggota baru NIS: 11111'),
(10, '2026-03-11 19:39:26', 'Admin', 'Menghapus anggota NIS: 11111'),
(11, '2026-03-11 19:40:25', 'Admin', 'Menambah Buku: aaaaa'),
(12, '2026-03-11 19:40:38', 'Admin', 'Mengedit Buku ID: 123'),
(13, '2026-03-11 19:40:41', 'Admin', 'Menghapus Buku ID: 1234'),
(14, '2026-03-11 20:10:23', 'Admin', 'Mendaftarkan anggota baru NIS: 123'),
(15, '2026-03-11 20:50:24', 'Admin', 'Mengedit Buku ID: 3'),
(16, '2026-03-12 16:26:07', 'Admin', 'Logout dari sistem'),
(17, '2026-03-12 16:33:03', 'Admin', 'Logout dari sistem');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_peminjaman`
--

CREATE TABLE `tb_peminjaman` (
  `id_transaksi` int NOT NULL,
  `nis` varchar(20) DEFAULT NULL,
  `id_buku` varchar(10) DEFAULT NULL,
  `tgl_pinjam` date DEFAULT NULL,
  `tgl_jatuh_tempo` date DEFAULT NULL,
  `tgl_kembali` date DEFAULT NULL,
  `status` enum('Pinjam','Kembali') DEFAULT 'Pinjam',
  `denda` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `tb_peminjaman`
--

INSERT INTO `tb_peminjaman` (`id_transaksi`, `nis`, `id_buku`, `tgl_pinjam`, `tgl_jatuh_tempo`, `tgl_kembali`, `status`, `denda`) VALUES
(1, '123', '3', '2026-03-10', '2026-03-10', '2026-03-11', 'Kembali', 0),
(2, '123', '3', '2026-03-10', '2026-03-09', '2026-03-11', 'Kembali', 0),
(3, '123', '3', '2026-03-10', '2026-03-09', '2026-03-11', 'Kembali', 2000),
(4, '123', '123', '2026-03-10', '2026-03-10', '2026-03-11', 'Kembali', 1000),
(5, '123', '123', '2026-03-11', '2026-03-10', '2026-03-11', 'Kembali', 1000),
(6, '123', '3', '2026-03-10', '2026-03-10', '2026-03-11', 'Kembali', 1000),
(7, '123', '3', '2026-03-10', '2026-03-12', '2026-03-11', 'Kembali', 0),
(8, '123', '3', '2026-03-10', '2026-03-09', '2026-03-11', 'Kembali', 2000);

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `tb_admin`
--
ALTER TABLE `tb_admin`
  ADD PRIMARY KEY (`id_admin`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `tb_anggota`
--
ALTER TABLE `tb_anggota`
  ADD PRIMARY KEY (`nis`);

--
-- Indeks untuk tabel `tb_buku`
--
ALTER TABLE `tb_buku`
  ADD PRIMARY KEY (`id_buku`);

--
-- Indeks untuk tabel `tb_log`
--
ALTER TABLE `tb_log`
  ADD PRIMARY KEY (`id_log`);

--
-- Indeks untuk tabel `tb_peminjaman`
--
ALTER TABLE `tb_peminjaman`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `nis` (`nis`),
  ADD KEY `id_buku` (`id_buku`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tb_admin`
--
ALTER TABLE `tb_admin`
  MODIFY `id_admin` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `tb_log`
--
ALTER TABLE `tb_log`
  MODIFY `id_log` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT untuk tabel `tb_peminjaman`
--
ALTER TABLE `tb_peminjaman`
  MODIFY `id_transaksi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `tb_peminjaman`
--
ALTER TABLE `tb_peminjaman`
  ADD CONSTRAINT `tb_peminjaman_ibfk_1` FOREIGN KEY (`nis`) REFERENCES `tb_anggota` (`nis`) ON DELETE CASCADE,
  ADD CONSTRAINT `tb_peminjaman_ibfk_2` FOREIGN KEY (`id_buku`) REFERENCES `tb_buku` (`id_buku`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
