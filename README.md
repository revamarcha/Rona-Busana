
# Rona Busana

**Sistem Informasi Penyewaan Pakaian Berbasis Web**

Rona Busana merupakan aplikasi berbasis web yang dikembangkan menggunakan Laravel untuk mempermudah proses penyewaan pakaian. Sistem ini menghubungkan vendor sebagai penyedia pakaian dengan pengguna yang ingin menyewa pakaian.

## Fitur Utama

- Registrasi dan login pengguna.
- Pengelolaan akun berdasarkan role.
- Superadmin untuk mengelola sistem.
- Vendor untuk mengelola pakaian yang disewakan.
- Pengguna untuk melihat dan menyewa pakaian.
- Pemesanan dan pembayaran.
- Pengambilan dan pengembalian pakaian.
- Review setelah penyewaan.

## Role Pengguna

1. **Superadmin** – Mengelola dan mengawasi seluruh sistem.
2. **Vendor** – Mengelola data pakaian yang disewakan.
3. **Pengguna** – Melihat katalog dan melakukan penyewaan pakaian.

## Teknologi

- Laravel
- PHP
- PostgreSQL
- HTML
- CSS
- JavaScript

## Status Pengembangan

Project ini sedang dalam tahap pengembangan untuk memenuhi tugas Ujian Akhir Semester (UAS).

## Pengembang

Kelompok Project UAS Rona Busana.

## Deployment gratis dengan Neon dan Render

Render menjalankan aplikasi sebagai Docker web service pada paket Free, sedangkan Neon menyediakan PostgreSQL pada paket Free. Buat service dari branch `main` menggunakan `render.yaml`, lalu masukkan `DB_URL` sebagai environment variable rahasia di Render menggunakan pooled connection string Neon dengan SSL. `APP_KEY` dibuat otomatis oleh konfigurasi Render; migrasi database dijalankan saat service mulai.

Paket gratis memiliki batas penggunaan. Render dapat menidurkan service setelah tidak aktif dan filesystem service bersifat sementara; Neon Free memiliki batas compute dan penyimpanan. Jangan menyimpan data penting di filesystem aplikasi. Penggunaan berlebih dapat menangguhkan service atau meminta peningkatan paket, jadi pantau kuota dan jangan mengaktifkan paket berbayar jika harus tetap gratis.
