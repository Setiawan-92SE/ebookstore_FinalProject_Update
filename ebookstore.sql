--
-- File generated with SQLiteStudio v3.4.21 on Wed Jun 17 10:17:14 2026
--
-- Text encoding used: System
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Table: android_metadata
CREATE TABLE IF NOT EXISTS android_metadata (locale TEXT);
INSERT INTO android_metadata (locale) VALUES ('en_US');

-- Table: books
CREATE TABLE IF NOT EXISTS books (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      judul TEXT NOT NULL,
      penulis TEXT NOT NULL,
      kategori TEXT NOT NULL REFERENCES categories(nama)
        ON DELETE RESTRICT ON UPDATE CASCADE,
      harga REAL NOT NULL DEFAULT 0,
      deskripsi TEXT NOT NULL,
      cover_url TEXT,
      stok INTEGER NOT NULL DEFAULT 0,
      status TEXT NOT NULL DEFAULT 'pending',
      seller_id INTEGER REFERENCES users(id)
        ON DELETE SET NULL ON UPDATE CASCADE
    );
INSERT INTO books (id, judul, penulis, kategori, harga, deskripsi, cover_url, stok, status, seller_id) VALUES (1, 'Laskar Pelangi', 'Andrea Hirata', 'Fiksi', 85000.0, 'Novel tentang semangat anak-anak Belitung.', NULL, 50, 'approved', 1);
INSERT INTO books (id, judul, penulis, kategori, harga, deskripsi, cover_url, stok, status, seller_id) VALUES (2, 'Atomic Habits', 'James Clear', 'Pengembangan Diri', 120000.0, 'Cara membangun kebiasaan baik.', NULL, 30, 'approved', 1);
INSERT INTO books (id, judul, penulis, kategori, harga, deskripsi, cover_url, stok, status, seller_id) VALUES (3, 'Sapiens', 'Yuval Noah Harari', 'Non-Fiksi', 135000.0, 'Sejarah singkat umat manusia.', NULL, 25, 'approved', 1);
INSERT INTO books (id, judul, penulis, kategori, harga, deskripsi, cover_url, stok, status, seller_id) VALUES (4, 'Clean Code', 'Robert C. Martin', 'Teknologi', 150000.0, 'Panduan menulis kode bersih.', NULL, 20, 'approved', 1);
INSERT INTO books (id, judul, penulis, kategori, harga, deskripsi, cover_url, stok, status, seller_id) VALUES (5, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Bisnis', 95000.0, 'Pelajaran keuangan dua sudut pandang.', NULL, 40, 'approved', 1);
INSERT INTO books (id, judul, penulis, kategori, harga, deskripsi, cover_url, stok, status, seller_id) VALUES (6, 'Buku Menunggu Approval', 'Penulis Baru', 'Fiksi', 75000.0, 'Contoh buku pending persetujuan admin.', NULL, 10, 'pending', 1);

-- Table: cart
CREATE TABLE IF NOT EXISTS cart (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      user_id INTEGER NOT NULL REFERENCES users(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
      book_id INTEGER NOT NULL REFERENCES books(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
      qty INTEGER NOT NULL DEFAULT 1,
      UNIQUE(user_id, book_id)
    );

-- Table: categories
CREATE TABLE IF NOT EXISTS categories (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      nama TEXT NOT NULL UNIQUE,
      deskripsi TEXT,
      is_active INTEGER NOT NULL DEFAULT 1
    );
INSERT INTO categories (id, nama, deskripsi, is_active) VALUES (1, 'Fiksi', NULL, 1);
INSERT INTO categories (id, nama, deskripsi, is_active) VALUES (2, 'Non-Fiksi', NULL, 1);
INSERT INTO categories (id, nama, deskripsi, is_active) VALUES (3, 'Pengembangan Diri', NULL, 1);
INSERT INTO categories (id, nama, deskripsi, is_active) VALUES (4, 'Pendidikan', NULL, 1);
INSERT INTO categories (id, nama, deskripsi, is_active) VALUES (5, 'Teknologi', NULL, 1);
INSERT INTO categories (id, nama, deskripsi, is_active) VALUES (6, 'Bisnis', NULL, 1);

-- Table: orders
CREATE TABLE IF NOT EXISTS orders (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      buyer_id INTEGER NOT NULL REFERENCES users(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
      book_id INTEGER NOT NULL REFERENCES books(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
      qty INTEGER NOT NULL DEFAULT 1,
      total REAL NOT NULL DEFAULT 0,
      status TEXT NOT NULL DEFAULT 'pending',
      payment_status TEXT NOT NULL DEFAULT 'belum_bayar',
      created_at TEXT NOT NULL
    );

-- Table: users
CREATE TABLE IF NOT EXISTS users (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      nama TEXT NOT NULL,
      email TEXT NOT NULL UNIQUE,
      phone TEXT NOT NULL,
      password TEXT NOT NULL,
      role TEXT NOT NULL DEFAULT 'buyer',
      is_active INTEGER NOT NULL DEFAULT 1
    );
INSERT INTO users (id, nama, email, phone, password, role, is_active) VALUES (1, 'Demo Seller', 'seller@demo.com', '081234567890', 'seller123', 'seller', 1);
INSERT INTO users (id, nama, email, phone, password, role, is_active) VALUES (2, 'Demo Buyer', 'buyer@demo.com', '089876543210', 'buyer123', 'buyer', 1);
INSERT INTO users (id, nama, email, phone, password, role, is_active) VALUES (3, 'Administrator', 'admin@demo.com', '081111111111', 'admin123', 'admin', 1);

-- Table: wishlist
CREATE TABLE IF NOT EXISTS wishlist (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      user_id INTEGER NOT NULL REFERENCES users(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
      book_id INTEGER NOT NULL REFERENCES books(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
      UNIQUE(user_id, book_id)
    );

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
