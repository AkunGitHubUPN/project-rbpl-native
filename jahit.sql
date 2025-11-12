-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 12, 2025 at 09:16 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `jahit`
--

-- --------------------------------------------------------

--
-- Table structure for table `design`
--

CREATE TABLE `design` (
  `design_id` int(11) NOT NULL,
  `jenis_pakaian` varchar(50) NOT NULL,
  `gambar_design` mediumblob NOT NULL,
  `deskripsi_design` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `design`
--

INSERT INTO `design` (`design_id`, `jenis_pakaian`, `gambar_design`, `deskripsi_design`) VALUES
(9, 'PDH', 0x75706c6f6164732f363835306636643737333435655f313735303133363533352e706e67, 'bisa lengan pendek/panjang, kantong kancing kiri kanan. pakai bahan tebal seperti kain drill '),
(10, 'Gaun', 0x75706c6f6164732f363835306637376263306239355f313735303133363639392e6a7067, 'bisa tanpa lengan atau berlengan pendek. Siluet bentuk tubuh atau mengalir bebas. Pakai bahan ringan seperti satin, sifon, atau katun untuk tampilan elegan dan nyaman dipakai'),
(11, 'Celana Panjang', 0x75706c6f6164732f363835306637666162373633325f313735303133363832362e6a7067, 'potongan lurus atau slim fit. Ada kantong di sisi, kadang juga kantong belakang. Pakai bahan denim, katun, atau twill, tergantung kebutuhan'),
(12, 'Kebaya', 0x75706c6f6164732f363835306638373430393562355f313735303133363934382e6a7067, 'Bisa model klasik atau modern, bisa lengan panjang atau pendek dengan detail bordir atau payet. Potongan mengikuti lekuk tubuh, bisadipadukan dengan kain jarik atau rok. Pakai bahan brokat, sifon, atau satin untuk tampilan anggun dan elegan. '),
(13, 'Jaket tidak berkerah', 0x75706c6f6164732f363835306638636165646632365f313735303133373033342e6a7067, 'slim fit atau oversized, dengan resleting atau kancing depan. Ada kantong di sisi, kadang tambahan di dalam untuk kepraktisan. Pakai bahan denim, parasut, atau fleece, tergantung kebutuhan'),
(14, 'Baju Batik', 0x75706c6f6164732f363835306639356336303339305f313735303133373138302e6a7067, 'Bisa lengan pendek atau panjang, bahan & motif menyesuaikan pelanggan. Potongan longgar untuk kenyamanan, Pakai bahan katun, dobby, atau sutra agar nyaman dan tampak elegan.'),
(15, 'Blouse', 0x75706c6f6164732f363835306639623938323134355f313735303133373237332e6a7067, 'Bisa berlengan pendek, panjang, atau tanpa lengan, dengan potongan longgar atau fitted. Biasanya punya detail seperti ruffle, lipit, atau aksen pita. Pakai bahan ringan seperti sifon, katun, atau satin'),
(16, 'Jas', 0x75706c6f6164732f363835306661313633326330375f313735303133373336362e6a7067, 'Terdiri dari jas, celana, dan kadang rompi, dengan potongan yang rapi dan formal. Bisa model slim fit atau regular, biasanya dilengkapi kancing depan dan kantong. Pakai bahan wool, polyester, atau katun premium untuk tampilan elegan dan profesional. '),
(19, 'Kaos', 0x75706c6f6164732f363930363732633734323566375f313736323033303237392e4a5047, 'kaos aja deh');

-- --------------------------------------------------------

--
-- Table structure for table `pesanan`
--

CREATE TABLE `pesanan` (
  `pesanan_id` int(11) NOT NULL,
  `nama_pelanggan` varchar(50) NOT NULL,
  `nomor_telepon` varchar(11) DEFAULT NULL,
  `alamat` varchar(100) NOT NULL,
  `jenis_model` varchar(50) NOT NULL,
  `opsi_pengambilan` varchar(20) NOT NULL,
  `ukuran` text NOT NULL,
  `catatan` text NOT NULL,
  `quantity` int(11) NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  `status_pengerjaan` varchar(50) NOT NULL,
  `Warna` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pesanan`
--

INSERT INTO `pesanan` (`pesanan_id`, `nama_pelanggan`, `nomor_telepon`, `alamat`, `jenis_model`, `opsi_pengambilan`, `ukuran`, `catatan`, `quantity`, `tanggal_mulai`, `tanggal_selesai`, `status_pengerjaan`, `Warna`) VALUES
(60, 'Rina Sari', '83234824422', 'Jl. Merdeka No. 10, Yogyakarta', 'Kebaya', 'Pesanan diantar', '{\"Lingkar Tangan\": 20, \"Panjang Lengan Atas\": 50, \"Lingkar Pinggang\": 70}', 'Tambahkan renda di bagian lengan', 2, '2025-06-17', '2025-06-23', 'Penjahitan', 'f0be39'),
(61, 'Andi Pratama', '71248593214', 'Jl. Diponegoro No. 5, Jakarta', 'Jas', 'Pesanan diantar', '{\"Lingkar Perut\": 80, \"Lingkar Paha\": 55, \"Panjang Kaki\": 100}', 'Gunakan bahan premium', 1, '2025-08-02', '2025-08-12', '-', '359d73'),
(62, 'Lina Kusuma', '92384721653', 'Jl. Sudirman No. 20, Bandung', 'Gaun', 'Pesanan diantar', '{\"Lingkar Bahu\": 45, \"Panjang Bahu\": 40, \"Lingkar Pinggang\": 65}', 'Tambahkan aksen pita di bagian pinggang', 3, '2025-08-21', '2025-08-28', '-', '359d73'),
(63, 'Dani Setiawan', '54837216498', 'Jl. Ahmad Yani No. 30, Surabaya', 'Baju Batik', 'Pesanan diantar', '{\"Lingkar Tangan\": 18, \"Panjang Lengan Bawah\": 48, \"Lingkar Paha\": 60}', 'Motif batik harus tradisional', 2, '2025-07-01', '2025-07-09', '-', '359d73'),
(64, 'Rizki Saputra', '34217658903', 'Jl. Kartini No. 50, Medan', 'Jaket', 'Ambil di tempat', '{\"Lingkar Bahu\": 50, \"Lingkar Perut\": 85, \"Panjang Bahu\": 42}', 'Tambahkan lapisan tahan air', 4, '2025-06-27', '2025-07-06', 'Penjahitan', '359d73'),
(69, 'Fajar Nugraha', '72938410235', 'Jl. Pemuda No. 12, Yogyakarta', 'PDH', 'Pesanan diantar', '{\"Lingkar Bahu\": 48, \"Lingkar Pinggang\": 80, \"Panjang Bahu\": 45}', 'Tambahkan kantong dalam', 2, '2025-05-10', '2025-05-17', 'Selesai', 'ffff'),
(70, 'Nadya Putri', '81294736452', 'Jl. Sultan Agung No. 7, Bandung', 'Gaun', 'Pesanan diantar', '{\"Lingkar Pinggang\": 68, \"Lingkar Paha\": 55, \"Panjang Lengan Atas\": 52}', 'Gunakan bahan sutra', 1, '2025-05-15', '2025-05-22', 'Selesai', 'ffff'),
(71, 'Ardiansyah Malik', '62473819205', 'Jl. Hasanuddin No. 23, Jakarta', 'Celana Panjang', 'Pesanan diantar', '{\"Lingkar Paha\": 60, \"Panjang Kaki\": 90, \"Lingkar Perut\": 85}', 'Slimfit, tambahkan belt loop yang lebih kuat', 3, '2025-05-20', '2025-05-28', 'Selesai', 'ffff'),
(72, 'Lestari Dewi', '91427583921', 'Jl. Ahmad Yani No. 11, Surabaya', 'Blouse', 'Pesanan diantar', '{\"Lingkar Bahu\": 45, \"Panjang Bahu\": 40, \"Lingkar Pinggang\": 65}', 'Gunakan motif floral', 2, '2025-07-15', '2025-07-27', '-', '359d73'),
(74, 'Rahman', '123', 'tambakbayan', 'Jaket', 'Pesanan diantar', 'Lingkar Tangan: 1, Panjang Lengan Atas: 1, Lingkar Perut: 1', 'oke', 1, '2025-06-18', '2025-06-20', 'Penjahitan', 'd70e17'),
(75, 'Nobel', '777', 'apa dah', 'Jas', 'Ambil di tempat', '', '', 6, '2025-06-24', '2025-06-27', 'Selesai', 'f0be39'),
(76, 'test 1', '111', 'a', 'Blouse', 'Ambil di tempat', '', '', 1, '2025-11-02', '2025-11-12', 'Finishing', '359d73');

--
-- Triggers `pesanan`
--
DELIMITER $$
CREATE TRIGGER `before_insert_pesanan` BEFORE INSERT ON `pesanan` FOR EACH ROW BEGIN
  SET NEW.Warna = 
    CASE 
      WHEN DATEDIFF(NEW.tanggal_selesai, CURRENT_DATE) BETWEEN 1 AND 3 THEN 'd70e17'
      WHEN DATEDIFF(NEW.tanggal_selesai, CURRENT_DATE) BETWEEN 4 AND 9 THEN 'f0be39'
      WHEN DATEDIFF(NEW.tanggal_selesai, CURRENT_DATE) >= 10 THEN '359d73'
      ELSE 'ffff'
    END;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `before_update_pesanan` BEFORE UPDATE ON `pesanan` FOR EACH ROW BEGIN
  SET NEW.Warna = 
    CASE 
      WHEN DATEDIFF(NEW.tanggal_selesai, CURRENT_DATE) BETWEEN 1 AND 3 THEN 'd70e17'
      WHEN DATEDIFF(NEW.tanggal_selesai, CURRENT_DATE) BETWEEN 4 AND 9 THEN 'f0be39'
      WHEN DATEDIFF(NEW.tanggal_selesai, CURRENT_DATE) >= 10 THEN '359d73'
      ELSE 'ffff'
    END;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL,
  `username` varchar(20) NOT NULL,
  `password` varchar(8) NOT NULL,
  `name` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `username`, `password`, `name`) VALUES
(1, 'admin', '123', 'adminRahman');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `design`
--
ALTER TABLE `design`
  ADD PRIMARY KEY (`design_id`);

--
-- Indexes for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`pesanan_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `design`
--
ALTER TABLE `design`
  MODIFY `design_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `pesanan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
