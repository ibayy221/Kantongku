# Kantongku - Aplikasi Catatan Pengeluaran

Aplikasi Flutter yang sederhana dan lengkap untuk mencatat pengeluaran harian Anda.

## Fitur Utama

✅ **Catatan Pengeluaran**
- Tambah, lihat, dan hapus catatan pengeluaran
- Pilihan kategori (Makanan, Transportasi, Hiburan, Kesehatan, Belanja, Tagihan, Lainnya)
- Format mata uang Rupiah Indonesia
- Pemilihan tanggal untuk setiap pengeluaran

✅ **Tampilan Interaktif**
- Total pengeluaran real-time
- Daftar pengeluaran dengan kategori dan ikon
- Desain modern dengan Material Design 3
- Responsive layout untuk berbagai ukuran layar

✅ **Kompatibilitas**
- Berjalan di Chrome Web Browser
- Responsif untuk desktop dan tablet

## Instalasi dan Menjalankan

### Prasyarat

- Flutter SDK (versi 3.0.0 atau lebih tinggi)
- Chrome Browser

### Langkah-langkah

1. **Clone atau download project ini**
   ```bash
   cd Kantongku
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Jalankan di Chrome**
   ```bash
   flutter run -d chrome
   ```

4. **Untuk build production**
   ```bash
   flutter build web --release
   ```

   Hasil build akan tersimpan di folder `build/web/`

### Menjalankan Build Web Production

Setelah build, Anda bisa menjalankan aplikasi dengan:

- **Menggunakan Python (built-in di Windows):**
  ```bash
  cd build/web
  python -m http.server 8000
  ```

- **Menggunakan Node.js (jika terinstall):**
  ```bash
  cd build/web
  npx http-server
  ```

- **Menggunakan Live Server di VS Code:**
  - Install extension "Live Server" di VS Code
  - Klik kanan folder `build/web`
  - Pilih "Open with Live Server"

Kemudian buka browser ke `http://localhost:8000` atau sesuai port yang ditampilkan.

## Struktur Project

```
Kantongku/
├── lib/
│   └── Catatan-Pengeluaran.dart    # Widget utama aplikasi
├── web/
│   ├── index.html                   # Entry point HTML
│   ├── main.dart                    # Entry point Web (Web App)
│   └── manifest.json                # Konfigurasi PWA
├── pubspec.yaml                     # Dependensi dan konfigurasi
└── README.md                        # File ini
```

## Dependencies

- **flutter**: Framework UI
- **intl**: Format mata uang dan tanggal lokal Indonesia

## Cara Menggunakan Aplikasi

1. **Memilih Kategori**: Pilih kategori pengeluaran dari dropdown
2. **Input Nama**: Masukkan deskripsi pengeluaran (contoh: "Makan siang")
3. **Input Jumlah**: Masukkan nominal dalam Rupiah
4. **Pilih Tanggal**: Klik tombol tanggal untuk memilih tanggal transaksi
5. **Simpan**: Klik tombol "Simpan Pengeluaran"
6. **Lihat Daftar**: Semua pengeluaran ditampilkan di bawah, terurut dari terbaru
7. **Hapus**: Klik ikon delete untuk menghapus pengeluaran

## Konfigurasi Chrome

Aplikasi ini sudah dikonfigurasi untuk berjalan optimal di Chrome dengan:

- ✅ Responsive design untuk berbagai ukuran layar
- ✅ Service Worker untuk offline support (opsional)
- ✅ PWA (Progressive Web App) manifest
- ✅ Material Design untuk konsistensi UI

### Rekomendasi Chrome

Untuk pengalaman terbaik:
- Update Chrome ke versi terbaru
- Jalankan dalam mode fullscreen untuk tampilan optimal
- Gunakan Chrome DevTools (F12) untuk inspect layout

## Troubleshooting

### Error "Package not found"
```bash
flutter pub get
```

### Chrome tidak bisa connect
- Pastikan Chrome sudah ter-install
- Run: `flutter config --enable-web`
- Jalankan: `flutter run -d chrome`

### Port 8000 sudah digunakan
```bash
python -m http.server 8001
# atau gunakan port lain
```

## Pengembangan Lebih Lanjut

Ide fitur tambahan:
- 📊 Grafik statistik pengeluaran
- 💾 Simpan data ke Firebase
- 📱 Aplikasi Mobile (Android/iOS)
- 🔔 Notifikasi untuk reminder pengeluaran
- 📤 Export data ke CSV/Excel
- 🌙 Dark mode

## License

MIT License - Bebas digunakan dan dimodifikasi

## Support

Jika ada pertanyaan atau bug, silakan buat issue atau hubungi developer.

---

**Selamat menggunakan Kantongku! 💰**