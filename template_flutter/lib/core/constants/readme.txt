📦 Folder: core/constants
=============================

📘 Deskripsi:
--------------
Berisi semua konstanta global aplikasi yang nilainya statis dan sering dipakai di banyak tempat.

📂 Contoh isi:
--------------
- api_endpoints.dart   → berisi base URL & endpoint API
- app_colors.dart      → daftar warna global (ColorScheme)
- app_sizes.dart       → ukuran margin, padding, radius, spacing
- app_texts.dart       → teks-teks statis seperti label tombol, pesan error, dll

💡 Tujuan:
----------
- Memusatkan semua nilai tetap supaya mudah diubah di satu tempat.
- Menghindari hardcode nilai di UI atau controller.

✅ Best Practice:
-----------------
- Gunakan huruf besar dan snake_case untuk konstanta (misal: `BASE_URL`, `PRIMARY_COLOR`).
- Pisahkan berdasarkan kategori, jangan campur semua di satu file.
