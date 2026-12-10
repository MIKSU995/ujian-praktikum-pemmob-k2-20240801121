# LAPORAN UJIAN PRAKTIKUM PEMROGRAMAN MOBILE
## Sistem Pemesanan Ruang Diskusi Kampus (Study Room Booking #121)

---

### Identitas Mahasiswa
* **Nama Lengkap:** Fahmi Hartanto
* **NIM:** 20240801121
* **Kategori NIM:** Ganjil (Digit terakhir: `1`; Kode identifikasi: `#121`)
* **Kelas:** K2
* **Paket Soal:** Set B — *Study Room Booking*
* **Program Studi:** Teknik Informatika — Universitas Esa Unggul
* **Repositori GitHub:** `ujian-praktikum-pemmob-k2-20240801121`

---

### Ringkasan Pemenuhan Kriteria Penilaian

| No | Komponen Penilaian | Bobot | Implementasi Teknis pada Aplikasi (Ketentuan NIM Ganjil) |
| :- | :--- | :---: | :--- |
| 1 | Layout 5 Halaman, Navigasi & Theme | 20% | 5 halaman inti, *Navigation Drawer* + *Named Routes*, *GridView* 2 kolom, tema primer *Amber* dengan *Dark Mode* sebagai tampilan awal serta tombol *switch* *Light/Dark Mode*. |
| 2 | REST API CRUD | 20% | Model `RoomBooking` (`fromJson`, `toJson`), operasi HTTP `GET` (`?_limit=5`), `POST` (menyertakan atribut `nim: "20240801121"`), dan `DELETE` berdasarkan ID ruang. |
| 3 | Database Lokal Persisten | 25% | Penyimpanan data ke berkas lokal `room_bookings.json` menggunakan `path_provider` (dengan mekanisme sinkronisasi otomatis saat aplikasi dimuat). |
| 4 | Location Based Service (LBS) | 10% | Pengambilan koordinat `latitude` dan `longitude` secara otomatis melalui paket `geolocator` disertai koordinat *fallback* kampus saat izin lokasi dibatasi. |
| 5 | Internationalization (i18n) | 15% | Lokalisasi dua bahasa (`app_id.arb` dan `app_en.arb`) dengan Bahasa Indonesia sebagai bahasa bawaan sesuai ketentuan NIM Ganjil serta tombol pengubah bahasa pada *AppBar* dan halaman pengaturan. |
| 6 | Testing & APK Release | 10% | 3 skenario pengujian otomatis (*Unit Test* model, *Unit Test* kalkulasi ringkasan, dan *Widget Test* antarmuka) lulus 100% (`All tests passed!`) dan kompilasi `app-release.apk`. |

---

### BAB 1. PENDAHULUAN

#### 1.1 Latar Belakang
Pengelolaan ruang diskusi dan ruang belajar mandiri di lingkungan perpustakaan maupun gedung kampus memerlukan pencatatan ketersediaan yang terstruktur agar tidak terjadi bentrok jadwal antar mahasiswa. Aplikasi **Study Room Booking #121** dikembangkan berbasis kerangka kerja Flutter untuk memfasilitasi mahasiswa dalam melihat daftar ruang diskusi, mencatat lokasi pemesanan berbasis koordinat geografis, serta mengelola ringkasan reservasi secara luring maupun daring.

#### 1.2 Spesifikasi Ketentuan NIM Ganjil (`20240801121`)
Berdasarkan digit terakhir NIM ganjil (`1`), aplikasi dikonfigurasi secara khusus dengan parameter berikut:
1. **Pola Navigasi:** Menggunakan *Navigation Drawer* yang dipadukan dengan *Named Routes* (`/` dan `/portal`) serta `Navigator.push`.
2. **Tata Letak Daftar Ruang:** Menggunakan komponen `GridView.builder` dengan konfigurasi 2 kolom (`crossAxisCount: 2`).
3. **Skema Tema Antarmuka:** Menggunakan warna primer *Amber* (`Colors.amber`) dengan mode awal *Dark Mode* serta opsi peralihan ke *Light Mode*.
4. **Bahasa Bawaan Aplikasi:** Menggunakan Bahasa Indonesia (`id`) sebagai bahasa awal dan mendukung peralihan dinamis ke Bahasa Inggris (`en`).
5. **Identitas Judul:** Memuat tiga digit terakhir NIM (`#121`) pada judul bilah aplikasi (*AppBar*).

---

### BAB 2. ARSITEKTUR SISTEM DAN STRUKTUR DIREKTORI

Kode sumber disusun secara modular dengan memisahkan lapisan model data, layanan eksternal/penyimpanan, dan antarmuka pengguna ke dalam direktori berikut:

```text
ujian_praktikum/
├── l10n.yaml                               # Konfigurasi pembangkitan kelas lokalisasi
├── lib/
│   ├── main.dart                           # Titik masuk aplikasi, konfigurasi tema Amber & routing
│   ├── l10n/
│   │   ├── app_en.arb                      # Kamus lokalisasi Bahasa Inggris
│   │   ├── app_id.arb                      # Kamus lokalisasi Bahasa Indonesia
│   │   └── app_localizations.dart          # Kelas lokalisasi hasil kompilasi Flutter
│   ├── models/
│   │   └── room_booking.dart               # Model data RoomBooking (fromJson, toJson, kalkulasi)
│   ├── screens/
│   │   ├── splash_screen.dart              # Halaman 1: Splash / Onboarding identitas mahasiswa
│   │   ├── portal_screen.dart              # Halaman 2, 4, 5 & Navigation Drawer utama
│   │   └── detail_reservasi_screen.dart    # Halaman 3: Detail ruang, form pemesan & ambil LBS
│   └── services/
│       ├── api_service.dart                # Integrasi REST API (GET, POST, DELETE)
│       ├── lbs_service.dart                # Layanan koordinat lokasi menggunakan geolocator
│       └── storage_service.dart            # Penyimpanan persisten room_bookings.json
├── test/
│   └── widget_test.dart                    # Pengujian Unit Test dan Widget Test
├── release/
│   └── app-release.apk                     # Berkas instalasi Android hasil build release
└── screenshots/                            # Dokumentasi visual antarmuka dan pengujian
```

---

### BAB 3. DOKUMENTASI VISUAL ANTARMUKA DAN PENGUJIAN

#### 3.1 Halaman *Splash* / *Onboarding* (`Dark Mode` Awal)
![Halaman Splash Study Room Booking #121](screenshots/01_splash_screen.jpeg)

**Penjelasan:**
* Menampilkan halaman awal aplikasi dalam mode tema bawaan **Dark Mode** dengan aksen warna primer **Amber** (`Colors.amber`) sesuai ketentuan NIM ganjil.
* Bilah aplikasi (*AppBar*) memuat identitas judul **Study Room Booking #121** serta ikon pengubah bahasa di sudut kanan atas.
* Bagian tengah menampilkan ikon pintu berwarna *Amber*, nama aplikasi, identitas mahasiswa (**Fahmi Hartanto • NIM: 20240801121**), dan tombol **Pesan Ruang** untuk masuk ke halaman portal utama (`/portal`).

#### 3.2 Halaman Portal Daftar Ruang (`GridView` 2 Kolom & *Navigation Drawer*)
![Halaman Portal dan Navigation Drawer](screenshots/02_portal_drawer_grid.jpeg)

**Penjelasan:**
* Menampilkan halaman portal utama (`/#/portal`) dengan tata letak daftar ruang berbentuk **`GridView` 2 kolom** (terlihat kartu ruang `#2 Ruang Kolaborasi Digital B` beserta keterangan lokasi, fasilitas, dan tombol hapus `DELETE`).
* Panel **Navigation Drawer** di sisi kiri menampilkan identitas pengguna (**Fahmi Hartanto**, **NIM: 20240801121 (#121)**) serta tiga menu navigasi utama: **Nama Ruang**, **Ringkasan Reservasi (0)**, dan **Ruang Dipesan**.
* Pada sudut kanan atas *AppBar* tersedia tombol cepat pengubah bahasa (**ID**) dan tombol pengubah tema (**Light/Dark Mode**).

#### 3.3 Halaman Ringkasan Reservasi
![Halaman Ringkasan Reservasi](screenshots/03_ringkasan_reservasi.jpeg)

**Penjelasan:**
* Menampilkan halaman ringkasan reservasi yang menghitung total ruang yang sedang dipesan oleh pengguna (**Ruang Dipesan: 0** saat belum ada reservasi aktif).
* Mendukung pembaruan status secara dinamis seiring penambahan atau penghapusan data reservasi yang tersinkronisasi dengan penyimpanan lokal (`room_bookings.json`).

#### 3.4 Halaman Pengaturan Profil, Tema, dan Bahasa
![Halaman Pengaturan Tema dan Bahasa](screenshots/04_pengaturan_tema_bahasa.jpeg)

**Penjelasan:**
* Menampilkan kartu profil mahasiswa (**Fahmi Hartanto**, **NIM: 20240801121 • Ruang Dipesan: 0**).
* Menyediakan sakelar (*switch*) **Mode Gelap** untuk beralih antara tampilan *Light Mode* dan *Dark Mode*.
* Menyediakan tombol **Bahasa / Language (ID / EN)** untuk mengubah bahasa antarmuka secara langsung antara Bahasa Indonesia (`id`) dan Bahasa Inggris (`en`).

#### 3.5 Hasil Kompilasi APK Release & Pengujian Otomatis (`flutter test`)
![Hasil Build APK Release dan Flutter Test](screenshots/05_build_apk_dan_testing.jpeg)

**Penjelasan:**
* Perintah `flutter build apk --release` berhasil membangun berkas instalasi Android `build\app\outputs\flutter-apk\app-release.apk` berukuran **50.3MB**, yang kemudian disalin ke direktori `release\app-release.apk`.
* Perintah `flutter test` menjalankan seluruh skenario pengujian otomatis dan menghasilkan status **`00:03 +3: All tests passed!`** (seluruh 3 skenario pengujian lulus 100%).
