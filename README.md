# Laporan Praktikum Pemrograman Mobile

**Nama**        : Putri Isnaini Laksita Utami  
**NIM**         : H1D024078  
**Shift**       : Awal H / Akhir E  
**Praktikum**   : Pemrograman Mobile (Dart & Flutter)

---

## 📝 Tugas Pertemuan 1
**Hari, Tanggal**: Rabu, 21 Oktober 2026  
**Materi**: Instalasi Lingkungan Flutter & Dasar Bahasa Pemrograman Dart

### Penjelasan Teknis
1. **Instalasi & Konfigurasi Environment:**
   - Menyiapkan Java Development Kit (JDK) dan Android Studio beserta Android SDK serta Android Virtual Device (AVD).
   - Mengunduh Flutter SDK dan mendaftarkan direktori `bin` ke *System Environment Variables* (`Path`) agar perintah CLI seperti `flutter doctor`, `flutter create`, dan `flutter run` dapat dijalankan secara global dari terminal maupun IDE.
2. **Sintaksis & Paradigma Pemrograman Dart:**
   - Mempraktikkan dasar bahasa Dart melalui DartPad, meliputi tipe data (`int`, `double`, `String`, `bool`) serta inferensi tipe `var`.
   - Menerapkan operasi matematika dan logika serta struktur kontrol alur program (`if`/`else`, `for`, `while`).
   - Menerapkan modularisasi dengan fungsi, pemrograman berorientasi objek (`class`, konstruktor, method), serta penggunaan pustaka bawaan dengan `import` (`dart:math`).
   - Menangani kesalahan runtime menggunakan blok `try`/`on`/`catch` dan mengeksekusi proses asinkronus menggunakan `Future`, `async`, dan `await`.

### Penjelasan Non Teknis
1. **Kesiapan Infrastruktur & Alat Kerja:** Memastikan seluruh perangkat lunak dan dependensi pengembangan terpasang dengan baik sehingga proses kompilasi aplikasi mobile lintas platform dapat berjalan tanpa kendala teknis.
2. **Pembentukan Pola Pikir Komputasional:** Melatih logika pemrograman terstruktur mulai dari pengelolaan tipe data, alur kendali, hingga pengelompokan kode ke dalam fungsi dan kelas yang rapi.
3. **Efisiensi Pengembangan Lintas Platform:** Memahami bagaimana kombinasi Dart dan Flutter memungkinkan pembangunan aplikasi Android maupun iOS dari satu basis kode (*single codebase*).

**Kesimpulan Praktikum:**  
Pada pertemuan pertama, konfigurasi lingkungan pengembangan Flutter serta pemahaman dasar bahasa pemrograman Dart menjadi fondasi utama sebelum masuk ke pembuatan antarmuka aplikasi. Dengan menguasai tipe data, struktur kontrol, fungsi, OOP, penanganan eksepsi, dan pemrograman asinkronus (`async`/`await`), mahasiswa siap membangun aplikasi Flutter yang terstruktur pada pertemuan-pertemuan berikutnya.

---

## 📝 Tugas Pertemuan 2
**Hari, Tanggal**: Rabu, 28 Oktober 2026  
**Materi**: Pengenalan Framework Flutter, Widget Dasar & Desain UI ([lib/](lib/))

| Hello World | Widget Column |
| :---: | :---: |
| ![Hello World](docs/tugas-2c.png) | ![Widget Column](docs/tugas-2d.png) |

| List Data Produk | Form Produk |
| :---: | :---: |
| ![List Data Produk](docs/tugas-2a.png) | ![Form Produk](docs/tugas-2b.png) |

### Penjelasan Teknis
1. **Inisialisasi & Struktur Project Flutter:**
   - Membuat project Flutter `tokokita` dengan struktur standar (`android/`, `ios/`, `lib/`, `test/`, dan `pubspec.yaml` untuk manajemen dependensi).
2. **StatelessWidget vs StatefulWidget:**
   - Menerapkan `StatelessWidget` untuk komponen statis (`HelloWorld`, `ColumnWidget`, `RowWidget`, dan `ProdukDetail`).
   - Menerapkan `StatefulWidget` untuk komponen interaktif yang menyimpan state (`ProdukForm` dengan `TextEditingController` dan `ProdukPage`).
3. **Tata Letak, Form, & ListView:**
   - Mengatur tata letak vertikal (`Column`) dan horizontal (`Row`), membuat form input produk (`TextField`, `ElevatedButton`), mengirim data ke halaman detail melalui `Navigator.push` + `MaterialPageRoute`, serta menampilkan daftar produk menggunakan `ListView`, `Card`, dan `ListTile`.

### Penjelasan Non Teknis
1. **Pemisahan File & Keterbacaan Kode:** Memisahkan widget dan halaman ke dalam file terpisah di folder `lib/` serta subfolder `lib/ui/` agar kode lebih modular dan mudah dipelihara.
2. **Pengalaman Pengguna Awal:** Menyusun antarmuka Material Design dasar (`Scaffold`, `AppBar`, `Card`) sebagai kerangka awal aplikasi toko.

**Kesimpulan Praktikum:**  
Pada pertemuan kedua, praktikum membahas pembuatan project Flutter serta penyusunan antarmuka dasar menggunakan berbagai widget Material Design (`Scaffold`, `AppBar`, `Column`, `Row`, `TextField`, `ElevatedButton`, `ListView`, `Card`, dan `ListTile`), serta perpindahan halaman sederhana dengan `Navigator.push`.

---

## 📝 Tugas Pertemuan 3
**Hari, Tanggal**: Rabu, 4 November 2026  
**Materi**: Routes, Side Menu, Login & Local Storage (`shared_preferences`) ([lib/](lib/))

| Login Page | Home Page | Sidemenu |
| :---: | :---: | :---: |
| ![Login Page](docs/tugas-3a.png) | ![Home Page](docs/tugas-3b.png) | ![Sidemenu](docs/tugas-3c.png) |

### Penjelasan Teknis
1. **Integrasi Local Storage (`shared_preferences`):**
   - Menambahkan dependensi `shared_preferences` pada `pubspec.yaml` untuk menyimpan dan mengambil data sesi pengguna secara lokal pada perangkat.
2. **Halaman Login & Validasi:**
   - Membangun `LoginPage` (`lib/login_page.dart`) dengan `TextEditingController` untuk username dan password, menyimpan username ke `SharedPreferences` melalui `_saveUsername()`, serta menampilkan dialog konfirmasi (`AlertDialog`) menggunakan `showDialog`.
3. **Routes & Side Menu (`Drawer`):**
   - Membangun `HomePage` (`lib/home_page.dart`) yang membaca username tersimpan lewat `_loadUsername()`, `AboutPage` (`lib/about_page.dart`), serta komponen `Sidemenu` (`lib/sidemenu.dart`) berbasis `Drawer` dan `ListTile` untuk navigasi antara halaman **Home** dan **About**.

### Penjelasan Non Teknis
1. **Persistensi Data Lokal:** Memahami cara menyimpan data ringan seperti status login atau identitas pengguna di penyimpanan lokal perangkat agar tetap tersedia saat berpindah halaman.
2. **Navigasi Terstruktur:** Menyediakan menu samping (*Side Menu*) yang konsisten untuk mempermudah pengguna berpindah antar halaman utama aplikasi.

**Kesimpulan Praktikum:**  
Pada pertemuan ketiga, praktikum membahas implementasi alur autentikasi sederhana, penyimpanan data lokal menggunakan `shared_preferences` secara asinkronus (`async`/`await`), dialog umpan balik (`AlertDialog`), serta navigasi antar halaman menggunakan `Drawer` dan `Navigator`.

---

## 📝 Tugas Pertemuan 4
**Hari, Tanggal**: Rabu, 11 November 2026  
**Materi**: Operasi CRUD dengan API CodeIgniter 4 — Bagian 1 (Model & UI `tokokita`) ([lib/](lib/))

| Login | Registrasi | List Produk |
| :---: | :---: | :---: |
| ![Login](docs/tugas-4a.png) | ![Registrasi](docs/tugas-4b.png) | ![List Produk](docs/tugas-4c.png) |

| Tambah Produk | Detail Produk | Ubah Produk |
| :---: | :---: | :---: |
| ![Tambah Produk](docs/tugas-4d.png) | ![Detail Produk](docs/tugas-4e.png) | ![Ubah Produk](docs/tugas-4f.png) |

### Penjelasan Teknis
1. **Perancangan Model Data (`lib/model/`):**
   - Membuat kelas model `Login` (`login.dart`), `Registrasi` (`registrasi.dart`), dan `Produk` (`produk.dart`) lengkap dengan *factory constructor* `fromJson` untuk pemetaan data JSON dari REST API CodeIgniter 4 (`toko-api`).
2. **Antarmuka Autentikasi (`lib/ui/`):**
   - Membangun `RegistrasiPage` (`registrasi_page.dart`) dan `LoginPage` (`login_page.dart`) menggunakan `Form`, `GlobalKey<FormState>`, serta `TextFormField` dengan validasi panjang karakter, format email (*RegExp*), dan konfirmasi password.
3. **Antarmuka CRUD Produk (`lib/ui/`):**
   - Membangun `ProdukPage` (`produk_page.dart`) dengan `ListView`, `Card`, `Drawer` menu logout, dan `ItemProduk` yang menampilkan data dummy.
   - Membangun `ProdukDetail` (`produk_detail.dart`) dengan tombol **EDIT** dan **DELETE** (disertai dialog konfirmasi `AlertDialog`), serta `ProdukForm` (`produk_form.dart`) yang mendukung dua mode: **Tambah Produk** dan **Ubah Produk**.

### Penjelasan Non Teknis
1. **Pemisahan Layer Model dan UI:** Mengelompokkan model data ke dalam `lib/model/` dan tampilan ke dalam `lib/ui/` untuk menjaga keteraturan arsitektur aplikasi.
2. **Alur CRUD Terintegrasi:** Memberikan pengalaman manajemen data produk yang utuh dari daftar, tambah, detail, ubah, hingga konfirmasi hapus sebelum dihubungkan ke backend API.

**Kesimpulan Praktikum:**  
Pada pertemuan keempat, praktikum membahas pembuatan spesifikasi REST API CodeIgniter 4 (`toko-api`) serta implementasi model data dan antarmuka lengkap aplikasi `tokokita` untuk fitur registrasi, login, daftar produk, detail produk, serta form tambah dan ubah produk.

---

## 📝 Tugas Pertemuan 5
**Hari, Tanggal**: Rabu, 18 November 2026  
**Materi**: Operasi CRUD & Autentikasi Berbasis REST API — Bagian 2 ([lib/](lib/))

| Dialog Sukses | Dialog Gagal | List Produk (API) | Menu Logout |
| :---: | :---: | :---: | :---: |
| ![Dialog Sukses](docs/tugas-5a.png) | ![Dialog Gagal](docs/tugas-5b.png) | ![List Produk API](docs/tugas-5c.png) | ![Menu Logout](docs/tugas-5d.png) |

### Penjelasan Teknis
1. **Modul Helper & Error Handling (`lib/helpers/`):**
   - Menambahkan dependensi `http` pada `pubspec.yaml` serta izin `INTERNET` pada `AndroidManifest.xml`.
   - Membuat `UserInfo` (`user_info.dart`) untuk menyimpan dan menghapus token serta `userID` di `SharedPreferences`.
   - Membuat `AppException` (`app_exception.dart`), `Api` (`api.dart`) untuk request HTTP `GET`, `POST`, dan `DELETE` dengan *Bearer token*, serta `ApiUrl` (`api_url.dart`) sebagai daftar endpoint REST API.
2. **Layer BLoC & Common Dialog Widget (`lib/bloc/`, `lib/widget/`):**
   - Mengimplementasikan `RegistrasiBloc`, `LoginBloc`, `LogoutBloc`, dan `ProdukBloc` sebagai penghubung antara UI dan REST API.
   - Membuat `SuccessDialog` (`success_dialog.dart`) dan `WarningDialog` (`warning_dialog.dart`) untuk umpan balik status operasi.
3. **Integrasi Penuh UI dengan API (`lib/ui/`, `lib/main.dart`):**
   - Memperbarui `main.dart` untuk memeriksa status login (`UserInfo().getToken()`) saat aplikasi dibuka.
   - Menghubungkan `RegistrasiPage`, `LoginPage`, `ProdukPage` (`FutureBuilder<List<Produk>>` dan tombol `Logout`), `ProdukForm` (`simpan` & `ubah`), serta `ProdukDetail` (`deleteProduk`) secara dinamis ke REST API.

### Penjelasan Non Teknis
1. **Arsitektur Terstruktur:** Memisahkan logika bisnis/jaringan (`bloc/` dan `helpers/`) dari antarmuka (`ui/` dan `widget/`) sehingga kode lebih mudah diuji dan dirawat.
2. **Keamanan & Pengalaman Pengguna:** Mengelola sesi autentikasi menggunakan token serta memberikan umpan balik dialog yang jelas saat operasi berhasil maupun gagal.

**Kesimpulan Praktikum:**  
Pada pertemuan kelima, seluruh alur autentikasi dan operasi CRUD aplikasi `tokokita` telah terhubung dengan REST API melalui layer `helpers` dan `bloc`, lengkap dengan pengelolaan sesi berbasis `SharedPreferences` serta dialog umpan balik `SuccessDialog` dan `WarningDialog`.
