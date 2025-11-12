📦 Folder: core
=====================================

📘 Deskripsi Umum:
-------------------------------------
Folder `core` adalah pondasi utama aplikasi Flutter.
Semua komponen di dalamnya bersifat global dan digunakan lintas fitur (features).

Tujuannya adalah untuk:
- Memisahkan konfigurasi & logic inti dari fitur.
- Menyediakan resource dan helper global.
- Menjaga struktur aplikasi tetap modular dan scalable.

-------------------------------------
📂 STRUKTUR UTAMA:
-------------------------------------
core/
 ┣ 📂 constants/
 ┣ 📂 errors/
 ┣ 📂 network/
 ┣ 📂 providers/
 ┣ 📂 theme/
 ┣ 📂 utils/
 ┣ 📂 config/          🟡 (optional)
 ┗ 📂 services/        🟡 (optional)


=====================================
📁 1️⃣ constants/
-------------------------------------
📘 Deskripsi:
Berisi semua konstanta (nilai tetap) yang digunakan di seluruh aplikasi,
seperti nama aplikasi, endpoint API, path aset, atau key shared preferences.

📂 Contoh file:
- `app_constants.dart` → Nama app, versi, locale default.
- `api_endpoints.dart` → URL dasar & endpoint API.
- `asset_paths.dart` → Path untuk gambar, ikon, font.

💡 Tips:
Gunakan format `PascalCase` untuk class dan `camelCase` untuk konstanta.


=====================================
📁 2️⃣ errors/
-------------------------------------
📘 Deskripsi:
Menampung semua definisi `Exception` dan `Failure` untuk error handling terstruktur.
Dipakai di seluruh layer data/domain agar penanganan error konsisten.

📂 Contoh file:
- `exceptions.dart` → Exception seperti `ServerException`, `CacheException`.
- `failures.dart` → Model `Failure` untuk mengembalikan error ke UI layer.

💡 Tips:
Pisahkan antara error teknis (Exception) dan logis (Failure).


=====================================
📁 3️⃣ network/
-------------------------------------
📘 Deskripsi:
Berisi setup untuk komunikasi jaringan (API).
Biasanya berisi konfigurasi client seperti `Dio`, interceptor, dan pengecekan koneksi internet.

📂 Contoh file:
- `api_client.dart` → Konfigurasi dasar Dio/http.
- `dio_interceptor.dart` → Logging, authentication token, dsb.
- `network_info.dart` → Mengecek koneksi (online/offline).

💡 Tips:
Pisahkan setup Dio dari logic fitur agar bisa digunakan di semua layer.


=====================================
📁 4️⃣ providers/
-------------------------------------
📘 Deskripsi:
Berisi semua provider global untuk Riverpod yang digunakan lintas fitur.
Biasanya provider yang terkait dengan theme, network, atau konfigurasi global.

📂 Contoh file:
- `network_provider.dart`
- `theme_provider.dart`
- `app_state_provider.dart`

💡 Tips:
Provider di sini **tidak** boleh bergantung pada fitur manapun.
Gunakan `Provider`, `StateProvider`, atau `FutureProvider` sesuai kebutuhan.


=====================================
📁 5️⃣ theme/
-------------------------------------
📘 Deskripsi:
Menampung semua pengaturan visual global aplikasi.
Biasanya meliputi warna, gaya teks, tema terang/gelap, padding, radius, dsb.

📂 Contoh file:
- `app_theme.dart`
- `color_schemes.dart`
- `text_styles.dart`

💡 Tips:
Gunakan satu sumber warna utama (`AppColors`) agar konsisten di seluruh aplikasi.


=====================================
📁 6️⃣ utils/
-------------------------------------
📘 Deskripsi:
Berisi kumpulan fungsi helper (utility) yang digunakan lintas fitur.
Biasanya fungsi ringan seperti format tanggal, validasi input, atau helper logika kecil.

📂 Contoh file:
- `date_utils.dart`
- `string_utils.dart`
- `validator.dart`

💡 Tips:
Jaga agar fungsi di `utils` tetap stateless dan tidak bergantung pada UI.


=====================================
📁 7️⃣ config/ 🟡 (optional tapi direkomendasikan)
-------------------------------------
📘 Deskripsi:
Berisi semua pengaturan environment atau konfigurasi build (dev, staging, prod).

📂 Contoh file:
- `env_config.dart` → Menyimpan base URL & variabel berbeda untuk tiap environment.
- `flavor_config.dart` → Mengatur “flavor” (mode aplikasi: dev / prod).

💡 Tips:
Gunakan `--dart-define` di build untuk inject config runtime, contoh:



=====================================
📁 8️⃣ services/ 🟡 (optional tapi direkomendasikan)
-------------------------------------
📘 Deskripsi:
Berisi service global yang bisa digunakan lintas fitur, 
biasanya non-API seperti notifikasi, storage lokal, logging, dsb.

📂 Contoh file:
- `notification_service.dart`
- `local_storage_service.dart`
- `logging_service.dart`

💡 Tips:
Pisahkan `network/` dan `services/` supaya tidak semua service dianggap HTTP-based.


=====================================
🎯 Kesimpulan:
-------------------------------------
- `core/` = pusat logic global (fondasi aplikasi)
- Semua fitur (`features/`) boleh menggunakan `core`, 
  tapi `core` **tidak boleh tahu** isi `features/`
- Tambahkan folder opsional `config/` & `services/` untuk skala project besar

Dengan struktur ini, aplikasi akan:
✅ Lebih mudah di-maintain  
✅ Modular dan scalable  
✅ Minim risiko crash karena dependensi silang  
✅ Sesuai dengan pola umum Riverpod + Clean Architecture
