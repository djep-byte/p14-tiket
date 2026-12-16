# GoTransit — PBKK Week 14

Aplikasi pemesanan tiket bus antarkota menggunakan CodeIgniter 4, SQL Server, MVC, Dompdf dan QR Code. Referensi: https://fajarbaskoro.blogspot.com/2023/05/pbkk-quiz-ci-aplikasi-pemesanan-tiket.html

## Instalasi Windows

1. Extract ke folder p14. Buka PowerShell pada folder yang berisi setup.ps1.
2. Jalankan `powershell -ExecutionPolicy Bypass -File .\setup.ps1` (internet dan Composer diperlukan; framework/vendor diunduh saat setup).
3. Buka SSMS dan jalankan database.sql sekali pada server SQL Server. Jangan jalankan ulang pada database yang sudah berisi tabel.
4. Edit site/.env: sesuaikan hostname, username, password dan port dengan konfigurasi SQL Server yang sudah berhasil pada P12. Pastikan PHP memiliki sqlsrv, intl, mbstring, gd, dom dan curl.
5. `cd site`, lalu `php spark serve`. Buka http://localhost:8080.
6. Daftar akun admin melalui halaman register, kemudian jalankan di SSMS: `USE GoTransitDB; UPDATE users SET role='admin' WHERE email='EMAIL_ADMIN_ANDA';` Ganti email dengan akun yang dibuat. Login ulang. Daftar akun kedua untuk customer.

## Alur demo

Customer mencari jadwal, memilih kursi, memasukkan identitas pemesan, mengunggah bukti transfer simulasi. Admin memeriksa bukti dan menyetujui. Customer mengunduh PDF dengan QR kode booking. Cek tiket menerima kode booking. Pembatalan tersedia sebelum pembayaran disetujui. Admin dapat mengelola bus, rute, jadwal, rekening, role dan melihat ringkasan penjualan. Untuk jadwal, masukkan ID bus/rute yang tampil pada panel dan tanggal format YYYY-MM-DD HH:mm:ss. Data awal menggunakan tanggal relatif saat database dibuat.

## Batasan

Demo akademik, bukan sistem produksi. Satu identitas pemesan per booking meski memilih beberapa kursi; pembayaran manual tanpa gateway; laporan berupa ringkasan dashboard; belum ada refund tiket berbayar. Tidak ada video atau screenshot hasil runtime yang dibuat-buat. Uji integrasi SQL Server dan Composer perlu dilakukan di Windows. Jangan gunakan rekening atau identitas asli untuk demo.

## Dokumentasi tugas

Deskripsi dan ruang lingkup: fitur di atas. Desain UI: landing pencarian, kartu jadwal, peta kursi, panel pesanan, panel admin dan tiket PDF. Rekam alur demo setelah pengujian dan embed video YouTube pada blog sesuai ketentuan dosen.

## SQL Server Connection Fix

Apabila terjadi error koneksi SQLSRV setelah instalasi dependency, gunakan driver yang telah disesuaikan.

Jalankan perintah berikut dari folder `site`:

```powershell
Copy-Item "patches\SQLSRV-Connection.php" "vendor\codeigniter4\framework\system\Database\SQLSRV\Connection.php" -Force
```

Kemudian jalankan aplikasi:

```powershell
php spark serve
```

## Implementation Status

- Instalasi CodeIgniter 4 berhasil.
- Database SQL Server berhasil dibuat.
- Koneksi database berhasil.
- Landing page dan data jadwal berhasil ditampilkan.
- Pengujian menyeluruh fitur customer dan admin belum dilakukan.

## Dokumentasi
<img width="2550" height="1473" alt="image" src="https://github.com/user-attachments/assets/62464bed-ac97-4c4f-b4f5-e7c05a250107" />

