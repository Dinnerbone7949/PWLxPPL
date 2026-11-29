# WatchMe — Platform Streaming & Manajemen Katalog Film

**WatchMe** adalah aplikasi web streaming dan penjelajahan katalog film yang dibangun menggunakan PHP Native dan MySQL. Platform ini menyediakan pengalaman menonton yang responsif dengan dukungan mode gelap/terang (*Dark & Light Mode*), pencarian multi-filter, manajemen daftar favorit secara *real-time*, serta panel administrator terintegrasi untuk pengelolaan data film.

---

## Daftar Isi

- [Fitur Utama](#fitur-utama)
- [Teknologi](#teknologi)
- [Arsitektur Sistem](#arsitektur-sistem)
  - [Struktur Direktori](#struktur-direktori)
- [Penggunaan](#penggunaan)
  - [Panduan Pengguna (Public)](#panduan-pengguna-public)
  - [Panduan Administrator](#panduan-administrator)
- [Kontribusi](#kontribusi)
- [Lisensi](#lisensi)

---

## Fitur Utama

### Pengguna (Public)
* **Eksplorasi & Pencarian Film**: Mencari judul film secara instan serta menyaring berdasarkan kategori usia (`PG`, `PG-13`, `R`, dll.), genre (`Animation`, `Action`, `Comedy`, dll.), dan tahun rilis.
* **Halaman Detail & Pemutar Film**: Menampilkan banner film, sinopsis lengkap, deskripsi singkat, durasi, daftar pemeran (*actors*), kategori, genre, serta pemutar video terintegrasi.
* **Daftar Favorit (*Favorites / My List*)**: Menambahkan atau menghapus film dari daftar favorit secara langsung (*asynchronous* tanpa *reload* halaman) menggunakan ikon hati, dilengkapi fitur pencarian khusus di dalam daftar favorit.
* **Tema Adaptif (*Dark & Light Mode*)**: Tampilan antarmuka menyesuaikan preferensi tema pengguna secara otomatis melalui pengaturan akun (`index.css` dan `light.css`).
* **Halaman Informasi Lengkap**: Dilengkapi halaman *About Us* (visi, misi, profil tim), *Privacy Policy*, dan *Help Center*.

### Administrator
* **Dashboard Manajemen Film**: Melihat seluruh katalog film dengan bilah pencarian khusus admin dan akses cepat untuk menambah atau menyunting film.
* **CRUD Film Transaksional**: Menambah, memperbarui, dan menghapus data film secara atomik menggunakan transaksi database (`PDO Transaction`) sehingga konsistensi data antar tabel tetap terjaga.
* **Manajemen Aset Poster**: Unggah gambar sampul (*cover*) dengan pratinjau langsung (*live preview*), validasi format (`jpg`, `jpeg`, `png`, `webp`), serta penghapusan file otomatis saat poster diperbarui atau film dihapus.
* **Sinkronisasi Relasi Otomatis**: Pengelolaan tag kategori dan genre berbasis *checkbox*, serta input pemeran (*actors*) dipisahkan koma yang otomatis membuat entri aktor baru jika belum tersedia di database.

---

## Teknologi

| Kategori | Teknologi / Alat | Keterangan |
| :--- | :--- | :--- |
| **Bahasa Backend** | PHP 8.x | Arsitektur prosedural modular dengan pola *Repository* & *Action* |
| **Database** | MySQL / MariaDB | Penyimpanan relasional dengan `PDO` (*Prepared Statements* & *Transactions*) |
| **Frontend** | HTML5, CSS3, JavaScript (ES6+) | Layout Flexbox/Grid, CSS Custom Properties (`:root`), dan `Fetch API` |
| **Tipografi & Ikon** | Google Fonts (`Poppins`), Inline SVG | Konsistensi tipografi modern dan ikon vektor ringan |
| **Web Server** | Apache / Nginx (Laragon / XAMPP) | Lingkungan pengembangan dan produksi lokal |

---

## Arsitektur Sistem

### Struktur Direktori

```text
pwl-ppl/
├── actions/                        # Endpoint pemrosesan form (POST) dan AJAX
│   ├── favorites/
│   │   └── toggle.php              # API JSON untuk toggle status favorit film
│   └── movies/
│       ├── add.php                 # Proses tambah film baru + upload poster
│       ├── update.php              # Proses pembaruan data film + sinkronisasi relasi
│       └── delete.php              # Proses hapus film + pembersihan file poster
├── assets/                         # Aset statis aplikasi
│   ├── images/
│   │   ├── banner/                 # Gambar banner halaman
│   │   ├── covers/                 # Direktori penyimpanan poster film hasil upload
│   │   └── logo/                   # Logo & favicon aplikasi (watchme.png)
│   └── profile/                    # Aset foto profil default
├── components/                     # Komponen UI reusable
│   ├── admin/
│   │   └── movie_banner.php        # Banner khusus halaman admin
│   └── public/
│       ├── description.php         # Komponen deskripsi singkat film
│       ├── footer.php              # Footer global aplikasi
│       ├── movie_banner.php        # Banner detail & halaman statis
│       ├── movie_cover.php         # Kartu poster film pada grid katalog
│       ├── navbar.php              # Navigasi utama aplikasi
│       ├── playmovie.php           # Komponen pemutar video film
│       └── synopsis.php            # Komponen sinopsis lengkap film
├── config/
│   └── database.php                # Konfigurasi koneksi PDO ke MySQL
├── middleware/
│   └── auth.php                    # Validasi sesi login (requireAuth) & peran (requireRole)
├── pages/                          # Halaman antarmuka pengguna
│   ├── admin/
│   │   ├── index.php               # Dashboard katalog film admin + pencarian
│   │   └── movies/
│   │       ├── add.php             # Form tambah film baru
│   │       └── moviepage.php       # Form edit & hapus detail film
│   └── public/
│       ├── about/                  # Halaman Tentang Kami & Tim Pengembang
│       ├── help/                   # Halaman Pusat Bantuan
│       ├── mylist/                 # Halaman Daftar Favorit pengguna
│       ├── privacy/                # Halaman Kebijakan Privasi
│       └── movies/
│           └── moviepage.php       # Halaman detail film, pemutar, & tombol favorit
├── repositories/                   # Lapisan query database (Data Access Layer)
│   ├── actor-repositories.php      # Query data pemeran film
│   ├── category-repositories.php   # Query data kategori film
│   ├── genre-repositories.php      # Query data genre film
│   ├── movie-repositories.php      # Query katalog, detail, favorit, & pencarian film
│   └── user-repositories.php       # Query data pengguna & preferensi tema
└── styles/                         # Stylesheet global
    ├── index.css                   # Tema Gelap (Dark Mode - Default)
    └── light.css                   # Tema Terang (Light Mode)
```

---

## Penggunaan

### Panduan Pengguna (Public)
1. **Menjelajahi & Mencari Film**: Buka halaman utama atau halaman pencarian, ketik kata kunci judul pada kolom **Search**, lalu tekan **Search**.
2. **Menonton & Melihat Detail**: Klik pada salah satu poster film untuk membuka `/pages/public/movies/moviepage.php?movie={id}`. Di halaman ini Anda dapat memutar film, membaca sinopsis, serta melihat daftar aktor, kategori, dan genre di panel samping.
3. **Menyimpan ke Favorit**: Pada halaman detail film, klik tombol **Add to Favorites** di atas panel informasi samping. Ikon hati akan berubah menjadi merah (**Favorited**) dan film langsung tersimpan ke halaman **My List / Favorites**. Klik kembali tombol tersebut untuk menghapusnya dari favorit.
4. **Mengubah Tema Tampilan**: Ubah preferensi tampilan antara *Dark Mode* dan *Light Mode* melalui pengaturan akun Anda.

### Panduan Administrator
1. **Akses Dashboard Admin**: Masuk menggunakan akun dengan peran `admin`, lalu buka `/pages/admin/index.php`.
2. **Menambah Film Baru**:
   * Klik tombol **Add Movies** di kanan atas daftar film.
   * Unggah gambar poster pada panel kiri (pratinjau akan muncul otomatis).
   * Isi **Title**, **Release Year**, **Duration (minutes)**, **Description**, **Sinopsis**, serta daftar **Actors** yang dipisahkan tanda koma (contoh: `Amy Poehler, Phyllis Smith, Bill Hader`).
   * Centang **Categories** dan **Genres** yang sesuai, lalu klik **Add Movie**.
3. **Mengubah atau Menghapus Film**:
   * Klik film yang ingin dikelola dari dashboard admin untuk membuka `/pages/admin/movies/moviepage.php?movie={id}`.
   * Ubah data atau unggah poster pengganti, lalu klik **Update Movie** untuk menyimpan perubahan.
   * Untuk menghapus film secara permanen beserta file posternya, klik tombol **Delete Movie** dan konfirmasi dialog penghapusan.

---

## Instalasi

1. **Download Proyek**
   Unduh atau *clone* repositori proyek ini ke komputer Anda, lalu ekstrak file jika berbentuk arsip (`.zip`).

2. **Simpan Database**
   * Buat database baru bernama `watchme` di MySQL/MariaDB.
   * Impor file database (`.sql`) ke dalam database tersebut.
   * Sesuaikan konfigurasi koneksi database pada `config/database.php` jika diperlukan.

3. **Jalankan Server PHP di Root**
   Buka terminal pada folder *root* proyek (`pwl-ppl/`), lalu jalankan perintah berikut (ganti `[port]` dengan port yang diinginkan, misalnya `8000`):
   ```bash
   php -S localhost:[port]
   ```

4. **Akses Aplikasi**
   Buka browser dan kunjungi URL berikut:
   ```text
   http://localhost:[port]
   ```

---

## Kontribusi

Proyek ini dikembangkan oleh tim dengan pembagian peran dan kontribusi sebagai berikut:

| Anggota Tim | Peran | Deskripsi Kontribusi |
| :--- | :--- | :--- |
| **Destin Ryoma Aryson** | Group Leader, Coding, Database, Design | Memimpin pengembangan proyek, merancang struktur database, mendesain antarmuka, serta mengimplementasikan kode utama aplikasi |
| **Vincent Chandra** | Coding, Design, Asset Finder | Membantu pengembangan kode aplikasi, perancangan desain antarmuka, serta pengumpulan aset visual |
| **Julian Vionaldo** | Insert Database, Asset Finder | Melakukan penginputan data katalog film ke dalam database serta pengumpulan aset visual |

---

## Lisensi

Proyek ini didistribusikan di bawah lisensi **MIT License**. Anda bebas menggunakan, menyalin, memodifikasi, dan mendistribusikan perangkat lunak ini untuk keperluan pembelajaran maupun pengembangan lebih lanjut dengan tetap mencantumkan pemberitahuan hak cipta asli.

```text
MIT License

Copyright (c) 2026 Developer Team WatchMe

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```