📦 Folder: core/theme
=============================

📘 Deskripsi:
--------------
Berisi konfigurasi tampilan global aplikasi (tema, warna, font, text style, dsb).

📂 Contoh isi:
--------------
- app_theme.dart       → setup MaterialTheme (light/dark mode)
- text_styles.dart     → font dan style teks global
- color_scheme.dart    → definisi warna utama dan secondary

💡 Tujuan:
----------
- Menyatukan gaya tampilan seluruh app.
- Memudahkan perubahan tema (dark/light mode) lewat satu tempat.

✅ Best Practice:
-----------------
- Gunakan `ThemeData` dan `ColorScheme` Flutter.
- Semua teks gunakan `TextTheme` agar konsisten.
- Hindari warna langsung di widget, pakai warna dari tema.
