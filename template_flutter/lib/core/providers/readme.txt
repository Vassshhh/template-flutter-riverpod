📦 Folder: core/providers
=============================

📘 Deskripsi:
--------------
Berisi provider global Riverpod yang digunakan lintas fitur (bukan hanya satu feature).

📂 Contoh isi:
--------------
- theme_provider.dart       → state tema (light/dark)
- app_config_provider.dart  → konfigurasi global aplikasi (mode debug, API env)
- network_provider.dart     → inisialisasi Dio client
- logger_provider.dart      → provider untuk logger global

💡 Tujuan:
----------
- Menyediakan state global yang bisa diakses dari mana saja.
- Mencegah duplikasi provider di tiap fitur.

✅ Best Practice:
-----------------
- Jangan menaruh provider spesifik fitur di sini (taruh di folder fitur).
- Provider global biasanya punya lifecycle sepanjang aplikasi (scope root).
