CREATE DATABASE klinik_kecantikan;
USE klinik_kecantikan;
CREATE TABLE user (
    id_user INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin','dokter','pasien') NOT NULL
);

CREATE TABLE admin (
    id_admin INT AUTO_INCREMENT PRIMARY KEY,
    id_user INT UNIQUE NOT NULL,
    nama_admin VARCHAR(100) NOT NULL,
    FOREIGN KEY (id_user) REFERENCES user(id_user) ON DELETE CASCADE
);

CREATE TABLE dokter (
    id_dokter INT AUTO_INCREMENT PRIMARY KEY,
    id_user INT UNIQUE NOT NULL,
    nama_dokter VARCHAR(100) NOT NULL,
    jenis_kelamin ENUM('L','P') NOT NULL,
    spesialis VARCHAR(100) NOT NULL,
    no_hp VARCHAR(20) UNIQUE,
    FOREIGN KEY (id_user) REFERENCES user(id_user) ON DELETE CASCADE
);

CREATE TABLE pasien (
    id_pasien INT AUTO_INCREMENT PRIMARY KEY,
    id_user INT UNIQUE NOT NULL,
    nama_pasien VARCHAR(100) NOT NULL,
    jenis_kelamin ENUM('L','P') NOT NULL,
    alamat TEXT NOT NULL,
    no_hp VARCHAR(20),
    FOREIGN KEY (id_user) REFERENCES user(id_user) ON DELETE CASCADE
);

CREATE TABLE treatment (
    id_treatment INT AUTO_INCREMENT PRIMARY KEY,
    nama_treatment VARCHAR(100) NOT NULL,
    harga INT NOT NULL,
    durasi_menit INT NOT NULL
);

CREATE TABLE produk (
    id_produk INT AUTO_INCREMENT PRIMARY KEY,
    nama_produk VARCHAR(100) NOT NULL,
    stok INT NOT NULL,
    harga INT NOT NULL
);

CREATE TABLE reservasi (
    id_reservasi INT AUTO_INCREMENT PRIMARY KEY,
    id_pasien INT NOT NULL,
    id_dokter INT NOT NULL,
    tanggal_reservasi DATE NOT NULL,
    jam_reservasi TIME NOT NULL,
    status_reservasi ENUM('Menunggu','Proses','Selesai','Batal') DEFAULT 'Menunggu',
    FOREIGN KEY (id_pasien) REFERENCES pasien(id_pasien),
    FOREIGN KEY (id_dokter) REFERENCES dokter(id_dokter)
);

CREATE TABLE transaksi (
    id_transaksi INT AUTO_INCREMENT PRIMARY KEY,
    id_pasien INT NOT NULL,
    id_reservasi INT NOT NULL,     
    id_treatment INT NOT NULL,     
    id_produk INT NULL,           
    jumlah_produk INT DEFAULT 0,  
    tanggal_transaksi DATE NOT NULL,
    total_harga INT NOT NULL,
    metode_pembayaran ENUM('Cash', 'Transfer', 'Debit') NOT NULL DEFAULT 'Cash',
    FOREIGN KEY (id_pasien) REFERENCES pasien(id_pasien),
    FOREIGN KEY (id_reservasi) REFERENCES reservasi(id_reservasi),
    FOREIGN KEY (id_treatment) REFERENCES treatment(id_treatment),
    FOREIGN KEY (id_produk) REFERENCES produk(id_produk)
);

INSERT INTO user (username, password, role) VALUES
('admin_erika', '123', 'admin'),
('admin_putra', '123', 'admin'),
('admin_siska', '123', 'admin'),
('dr_aulia', '123', 'dokter'),
('dr_rina', '123', 'dokter'),
('dr_dinda', '123', 'dokter'),
('dr_reza', '123', 'dokter'),
('dr_maya', '123', 'dokter'),
('dr_fitri', '123', 'dokter'),
('dr_lina', '123', 'dokter'),
('dr_yusuf', '123', 'dokter'),
('dr_santi', '123', 'dokter'),
('dr_bella', '123', 'dokter'),
('andi_pratama', '123', 'pasien'),
('budi_santoso', '123', 'pasien'),
('citra_lestari', '123', 'pasien'),
('dewi_sari', '123', 'pasien'),
('eko_wijaya', '123', 'pasien'),
('fajar_ramadhan', '123', 'pasien'),
('gina_putri', '123', 'pasien'),
('hendra_kurnia', '123', 'pasien'),
('indah_perwira', '123', 'pasien'),
('joko_susilo', '123', 'pasien');

INSERT INTO admin (id_user, nama_admin) VALUES
(1, 'Admin Erika'),
(2, 'Admin Putra'),
(3, 'Admin Siska');

INSERT INTO dokter (id_user, nama_dokter, jenis_kelamin, spesialis, no_hp) VALUES
(4, 'dr. Aulia', 'P', 'Facial Brightening', '0811111111'),
(5, 'dr. Rina', 'P', 'Laser Specialist', '0822222222'),
(6, 'dr. Dinda', 'P', 'Acne Care Expert', '0833333333'),
(7, 'dr. Reza', 'L', 'Botox & Anti Aging', '0811111114'),
(8, 'dr. Maya', 'P', 'Skin Booster & Filler', '0811111115'),
(9, 'dr. Fitri', 'P', 'Chemical Peeling', '0811111116'),
(10, 'dr. Lina', 'P', 'Mesotherapy', '0811111117'),
(11, 'dr. Yusuf', 'L', 'Dermatology Consultant', '0811111118'),
(12, 'dr. Santi', 'P', 'PRP Treatment Expert', '0811111119'),
(13, 'dr. Bella', 'P', 'Dark Spot Specialist', '0811111120');

INSERT INTO pasien (id_user, nama_pasien, jenis_kelamin, alamat, no_hp) VALUES
(14, 'Andi Pratama', 'L', 'Surabaya', '0812000001'),
(15, 'Budi Santoso', 'L', 'Sidoarjo', '0812000002'),
(16, 'Citra Lestari', 'P', 'Gresik', '0812000003'),
(17, 'Dewi Sari', 'P', 'Malang', '0812000004'),
(18, 'Eko Wijaya', 'L', 'Pasuruan', '0812000005'),
(19, 'Fajar Ramadhan', 'L', 'Mojokerto', '0812000006'),
(20, 'Gina Putri', 'P', 'Lamongan', '0812000007'),
(21, 'Hendra Kurnia', 'L', 'Kediri', '0812000008'),
(22, 'Indah Perwira', 'P', 'Blitar', '0812000009'),
(23, 'Joko Susilo', 'L', 'Tuban', '0812000010');

INSERT INTO treatment (nama_treatment, harga, durasi_menit) VALUES
('Facial Brightening', 150000, 60),
('Laser Wajah Glow', 500000, 90),
('Peeling Acne Premium', 250000, 45),
('Microdermabrasion', 300000, 60),
('Chemical Peeling', 400000, 75),
('Skin Rejuvenation', 450000, 90),
('Acne Core Treatment', 200000, 45),
('Hydra Facial Ultra', 350000, 60),
('Mesotherapy Lipolysis', 600000, 90),
('PRP Vampire Facial', 750000, 120);

INSERT INTO produk (nama_produk, stok, harga) VALUES
('Serum Glow & Bright', 20, 120000),
('Facial Wash Acne', 30, 50000),
('Night Cream Retinol', 15, 95000),
('Day Cream SPF 30', 25, 85000),
('Toner Refreshing', 40, 45000),
('Sunscreen SPF 50 PA+++', 35, 90000),
('Acne Spot Gel', 20, 70000),
('Moisturizer Ceramide', 30, 95000),
('Sheet Mask Collagen', 50, 25000),
('Eye Cream Peptide', 15, 110000);

INSERT INTO reservasi (id_pasien, id_dokter, tanggal_reservasi, jam_reservasi, status_reservasi) VALUES
(1, 1, '2026-06-01', '09:00:00', 'Selesai'),
(2, 2, '2026-06-01', '10:00:00', 'Selesai'),
(3, 3, '2026-06-02', '11:00:00', 'Selesai'),
(4, 4, '2026-06-02', '13:30:00', 'Selesai'),
(5, 5, '2026-06-03', '10:00:00', 'Selesai'),
(6, 6, '2026-06-03', '14:00:00', 'Selesai'),
(7, 7, '2026-06-04', '09:00:00', 'Selesai'),
(8, 8, '2026-06-04', '15:30:00', 'Selesai'),
(9, 9, '2026-06-05', '11:00:00', 'Selesai'),
(10, 10, '2026-06-05', '16:00:00', 'Selesai');

INSERT INTO transaksi (id_pasien, id_reservasi, id_treatment, id_produk, jumlah_produk, tanggal_transaksi, total_harga, metode_pembayaran) VALUES
(1, 1, 1, 1, 1, '2026-06-01', 270000, 'Cash'),
(2, 2, 2, 2, 0, '2026-06-01', 500000, 'Transfer'),
(3, 3, 3, 3, 1, '2026-06-02', 345000, 'Debit'),
(4, 4, 4, 4, 1, '2026-06-02', 385000, 'Cash'),
(5, 5, 5, 5, 1, '2026-06-03', 445000, 'Debit'),
(6, 6, 6, 6, 1, '2026-06-03', 540000, 'Transfer'),
(7, 7, 7, 7, 0, '2026-06-04', 200000, 'Cash'),
(8, 8, 8, 8, 1, '2026-06-04', 445000, 'Debit'),
(9, 9, 9, 9, 2, '2026-06-05', 650000, 'Cash'),
(10, 10, 10, 10, 1, '2026-06-05', 860000, 'Transfer');
