-- ==========================================
-- DATABASE E-COMMERCE VOLTMART
-- Toko Elektronik Online
-- ==========================================

USE voltmart_db;


-- ==========================================
-- 1. TABEL KATEGORI
-- ==========================================

CREATE TABLE kategori (
    id_kategori INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL,
    deskripsi TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;


-- ==========================================
-- 2. TABEL PRODUK
-- ==========================================

CREATE TABLE produk (
    id_produk INT AUTO_INCREMENT PRIMARY KEY,
    id_kategori INT NOT NULL,
    nama_produk VARCHAR(150) NOT NULL,
    deskripsi TEXT,
    spesifikasi TEXT,
    harga DECIMAL(12,2) NOT NULL,
    stok INT NOT NULL DEFAULT 0,
    gambar VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_kategori)
    REFERENCES kategori(id_kategori)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;


-- ==========================================
-- 3. TABEL PELANGGAN
-- ==========================================

CREATE TABLE pelanggan (
    id_pelanggan INT AUTO_INCREMENT PRIMARY KEY,
    nama_pelanggan VARCHAR(150) NOT NULL,
    alamat TEXT NOT NULL,
    no_hp VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;


-- ==========================================
-- 4. TABEL KERANJANG
-- ==========================================

CREATE TABLE keranjang (
    id_keranjang INT AUTO_INCREMENT PRIMARY KEY,
    id_pelanggan INT NOT NULL,
    id_produk INT NOT NULL,
    jumlah INT NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY unik_keranjang (id_pelanggan, id_produk),

    FOREIGN KEY (id_pelanggan)
    REFERENCES pelanggan(id_pelanggan)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

    FOREIGN KEY (id_produk)
    REFERENCES produk(id_produk)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;


-- ==========================================
-- 5. TABEL TRANSAKSI
-- ==========================================

CREATE TABLE transaksi (
    id_transaksi INT AUTO_INCREMENT PRIMARY KEY,
    id_pelanggan INT NOT NULL,
    tanggal_transaksi TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_harga DECIMAL(12,2) NOT NULL DEFAULT 0,
    metode_pembayaran VARCHAR(50) NOT NULL,
    status_transaksi VARCHAR(30) DEFAULT 'Menunggu',

    FOREIGN KEY (id_pelanggan)
    REFERENCES pelanggan(id_pelanggan)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;


-- ==========================================
-- 6. TABEL DETAIL TRANSAKSI
-- ==========================================

CREATE TABLE detail_transaksi (
    id_detail INT AUTO_INCREMENT PRIMARY KEY,
    id_transaksi INT NOT NULL,
    id_produk INT NOT NULL,
    jumlah INT NOT NULL,
    harga_satuan DECIMAL(12,2) NOT NULL,
    subtotal DECIMAL(12,2) NOT NULL,

    FOREIGN KEY (id_transaksi)
    REFERENCES transaksi(id_transaksi)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

    FOREIGN KEY (id_produk)
    REFERENCES produk(id_produk)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;


-- ==========================================
-- 7. DATA KATEGORI
-- ==========================================

INSERT INTO kategori (nama_kategori, deskripsi) VALUES
('Smartphone', 'Berbagai jenis smartphone'),
('Earphone', 'Headphone dan earphone'),
('Charger', 'Pengisi daya perangkat elektronik'),
('Aksesori', 'Aksesori pendukung elektronik');


-- ==========================================
-- 8. DATA PRODUK
-- ==========================================

INSERT INTO produk
(id_kategori, nama_produk, deskripsi, spesifikasi, harga, stok, gambar)
VALUES

(1, 'Samsung Galaxy A15',
'Smartphone Samsung untuk kebutuhan sehari-hari',
'RAM 8GB, Storage 128GB',
2999000, 15, 'samsung-a15.jpg'),

(1, 'iPhone 13',
'Smartphone Apple dengan performa tinggi',
'Storage 128GB, Kamera 12MP',
8999000, 10, 'iphone-13.jpg'),

(1, 'Xiaomi Redmi Note 13',
'Smartphone dengan layar AMOLED',
'RAM 8GB, Storage 256GB',
2799000, 20, 'redmi-note-13.jpg'),

(2, 'Redmi Buds 5',
'Earphone wireless dengan desain modern',
'Bluetooth, Noise Cancellation',
499000, 25, 'redmi-buds-5.jpg'),

(2, 'JBL Tune 520BT',
'Headphone wireless untuk mendengarkan musik',
'Bluetooth, Wireless',
699000, 12, 'jbl-tune-520bt.jpg'),

(3, 'Anker Charger 20W',
'Charger cepat untuk perangkat smartphone',
'Fast Charging 20W',
199000, 30, 'anker-20w.jpg'),

(3, 'Baseus Charger 30W',
'Charger dengan teknologi pengisian cepat',
'Fast Charging 30W',
249000, 18, 'baseus-30w.jpg'),

(4, 'Baseus Type-C Cable',
'Kabel data dan pengisian daya',
'USB Type-C',
79000, 40, 'baseus-cable.jpg');


-- ==========================================
-- 9. DATA PELANGGAN CONTOH
-- ==========================================

INSERT INTO pelanggan
(nama_pelanggan, alamat, no_hp)
VALUES
(
    'Pelanggan Contoh',
    'Palembang',
    '081234567890'
);


-- ==========================================
-- SELESAI
-- DATABASE VOLTMART BERHASIL DIRANCANG
-- ==========================================