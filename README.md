# perpusdigital - Sistem Informasi Perpustakaan Digital

Aplikasi manajemen perpustakaan berbasis Java Swing untuk mengelola data buku, anggota, transaksi peminjaman, serta perhitungan denda secara otomatis.

## ✨ Fitur Utama
- **Manajemen Buku & Anggota**: CRUD lengkap untuk pendataan buku dan siswa.
- **Transaksi Pinjam & Kembali**: Sistem pencatatan tanggal otomatis.
- **Hitung Denda Otomatis**: Logika denda berdasarkan keterlambatan pengembalian.
- **Pencarian Real-time**: Mencari judul buku atau nama anggota secara instan saat mengetik.
- **Laporan JasperReports**: Cetak laporan peminjaman dalam format PDF.

## 🚀 Library yang Digunakan
Proyek ini menggunakan library berikut untuk fungsionalitas dan tampilan:
- **flatlaf-3.7.jar**: Memberikan tampilan UI modern dan bersih (Flat Design).
- **jcalendar-1.4.jar**: Komponen pemilihan tanggal (Date Picker) pada form transaksi.
- **rs2xml.jar**: Memudahkan pengisian data dari Database ke JTable secara otomatis.
- **mysql-connector-j-9.5.0.jar**: Driver untuk menghubungkan Java dengan database MySQL.
- **jasperreports-6.20.0.jar**: Library utama untuk pembuatan laporan.
- **itextpdf-5.5.13.jar**: Pendukung untuk mengekspor laporan ke format PDF.

## 🛠️ Persiapan & Cara Menjalankan
1. **Database**: Import file database `.sql` (tersedia di folder proyek) ke phpMyAdmin.
2. **Koneksi**: Sesuaikan pengaturan username dan password database di kode program jika diperlukan.
3. **Library**: Pastikan semua file `.jar` di atas sudah ditambahkan ke dalam **Libraries** di NetBeans.
4. **Build & Run**: Tekan `F6` untuk menjalankan aplikasi.

---
Dibuat dengan ❤️ oleh [Mufiz Aja]
