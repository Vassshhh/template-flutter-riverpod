📦 Folder: core/network
=============================

📘 Deskripsi:
--------------
Berisi semua setup jaringan dan API client global.

📂 Contoh isi:
--------------
- dio_client.dart         → inisialisasi dan konfigurasi Dio (base URL, timeout, interceptor)
- api_interceptor.dart    → handle token, logging, refresh token
- api_response.dart       → model umum untuk response API (success/error)

💡 Tujuan:
----------
- Menyatukan semua konfigurasi network agar tidak duplikat.
- Meningkatkan keamanan (token, header) secara konsisten.

✅ Best Practice:
-----------------
- Gunakan base class seperti `ApiClient` untuk memanggil API di repository.
- Semua request dan response diproses di layer `data`, bukan di UI.
- Pastikan pakai interceptor untuk handle token dan error logging.
