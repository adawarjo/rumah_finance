# RumahTangga Finance

Aplikasi pencatatan keuangan rumah tangga berbasis PHP Native 8.2+, MySQL/MariaDB, Bootstrap 5, Chart.js, SweetAlert2, dan PWA.

## Instalasi lokal

1. Salin folder ini ke `htdocs` (XAMPP), `www` (Laragon), atau document root Apache.
2. Buat/import database dengan phpMyAdmin: jalankan `database.sql`.
3. Sesuaikan host, nama database, username, dan password di `config/config.php`.
4. Pastikan Apache memiliki `mod_rewrite` dan PHP dapat membaca/menulis session.
5. Buka `http://localhost/finance/register.php`, buat akun administrator keluarga, lalu masuk.

Registrasi membuat kategori pemasukan/pengeluaran dan metode pembayaran default untuk keluarga baru. Akun demo (email `demo@rumah.local`, password `Demo123!`) dibuat lewat `database/demo.sql`.

## PWA dan HTTPS

Service worker dan manifest berada di root. Jalankan melalui `localhost` atau HTTPS agar instalasi PWA diaktifkan browser. Beberapa CDN (Bootstrap, ikon, grafik, SweetAlert2, font) perlu koneksi internet. `offline.html` menjadi fallback ketika jaringan terputus.

## Pengingat rutin

Template yang due pada periode berjalan dibuat sebagai transaksi `pending`; saldo hanya menghitung transaksi terkonfirmasi. Kunci idempotensi `template + periode` mencegah transaksi ganda. Kunjungan aplikasi memproses jadwal bulanan; untuk cron, jalankan `php /path/ke/finance/cron/process.php` harian dari cPanel. Cron dan pemeriksaan saat aplikasi dibuka aman terhadap duplikasi.

## Yang tersedia

- Registrasi, login, logout, session timeout, pembatasan percobaan login, CSRF, hashing password.
- Ruang data keluarga, undang anggota dengan email akun terdaftar, kategori keluarga.
- CRUD pemasukan/pengeluaran, filter halaman dashboard, status pending, ekspor CSV, ringkasan dan grafik.
- Template berulang, transaksi pending, konfirmasi, pengingat dalam aplikasi, anggaran bulanan.
- Manifest, service worker, tampilan responsif, indikator jaringan, fallback offline.

## Batasan konfigurasi

Untuk produksi, pakai HTTPS, kredensial DB non-root, backup terjadwal, dan batasi izin direktori upload bila fitur lampiran ditambahkan. Ekspor laporan saat ini CSV yang dapat dibuka Excel; PDF/Excel native, IndexedDB queue untuk transaksi offline, push notification, serta editor template penuh dapat ditambahkan sebagai tahap berikutnya. Form transaksi online tidak mengklaim transaksi tersimpan ketika perangkat offline.
