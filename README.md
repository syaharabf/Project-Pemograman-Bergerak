<div align="center">

# 🕌 Sakinah App
### *Daily Worship Tracker — Sholat Wajib & Amalan Sunnah*

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Platform](https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://www.android.com)
[![Status](https://img.shields.io/badge/Status-UAS%20Project-0F766E?style=for-the-badge)](#)

Aplikasi mobile ringan berbasis **Flutter** untuk membantu mencatat, memantau, dan mengevaluasi konsistensi ibadah harian (sholat wajib & amalan sunnah) tanpa gangguan iklan.

[Fitur Utama](#-fitur-utama) • [Tangkapan Layar](#-tangkapan-layar) • [Cara Menjalankan](#-cara-menjalankan) • [Dokumen Publikasi](#-dokumen-publikasi)

</div>

---

## 📌 Tentang Proyek

**Sakinah App** dikembangkan untuk memenuhi **UAS Pemrograman Bergerak (PB26)** dengan fokus pada antarmuka yang bersih, ringan, dan fungsional. Aplikasi ini memudahkan pengguna mencatat ketepatan waktu sholat, cara pelaksanaan, lokasi, hingga progres amalan sunnah harian secara lokal di perangkat.

---

## ✨ Fitur Utama

| Modul | Deskripsi |
| :--- | :--- |
| **Dashboard Harian** | Menampilkan progres ibadah hari ini, jadwal sholat acuan, dan pengaturan lokasi. |
| **Detail Sholat Wajib** | Pencatatan status (*Tepat Waktu* / *Molor*), cara (*Berjamaah* / *Sendiri*), lokasi (*Masjid* / *Rumah* / *Kampus*), opsi *Rawatib*, dan catatan singkat. |
| **Amalan Sunnah** | *Checklist* harian untuk Tilawah Al-Qur'an, Sholat Dhuha, Sholat Rawatib, dan Puasa Sunnah. |
| **Rekap & Riwayat** | Ringkasan capaian ibadah harian dan riwayat tersimpan secara lokal di perangkat. |

---

## 📱 Tangkapan Layar

> *Simpan tangkapan layar dari Redmi Note 8 Anda ke folder `docs/screenshots/` agar tampil rapi di sini.*

| Dashboard | Detail Sholat | Amalan Sunnah | Statistik |
| :---: | :---: | :---: | :---: |
| ![Dashboard](docs/screenshots/dashboard.png) | ![Detail](docs/screenshots/detail.png) | ![Sunnah](docs/screenshots/sunnah.png) | ![Statistik](docs/screenshots/statistik.png) |

---

## 🛠️ Teknologi & Arsitektur

- **Framework:** Flutter (Material 3)
- **Bahasa:** Dart
- **Penyimpanan Lokal:** File JSON lokal (`dart:io`) — *dirancang ringan untuk lingkungan pengembangan; rencana migrasi ke SQLite/Hive pada rilis lanjutan.*
- **Pengujian Perangkat:** Redmi Note 8 (Android 9 / API 28)

---

## 🚀 Cara Menjalankan

1. **Clone repositori ini**

   ```bash
   git clone [https://github.com/USERNAME_ANDA/sakinah-app.git](https://github.com/USERNAME_ANDA/sakinah-app.git)
   cd sakinah-app

   
2. **Ambil dependency**
   
   ```bash
   flutter pub get


3. **Jalankan pada perangkat Android**
   
   ```bash
   flutter run

## 📄 Dokumen Publikasi

Dokumen persiapan publikasi aplikasi (Soal 2 — Bobot 20%) tersedia di:
