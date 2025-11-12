📦 Folder: core/utils
=============================

📘 Deskripsi:
--------------
Berisi fungsi-fungsi helper global yang berguna di banyak fitur.

📂 Contoh isi:
--------------
- date_formatter.dart    → fungsi format tanggal/waktu
- string_helper.dart     → manipulasi teks (capitalize, trim, dsb)
- number_helper.dart     → konversi angka, format uang
- validator.dart         → validasi input (email, password, dll)

💡 Tujuan:
----------
- Menghindari penulisan fungsi helper yang sama di banyak tempat.
- Menyediakan utilitas umum yang reusable.

✅ Best Practice:
-----------------
- Jangan letakkan fungsi yang hanya digunakan oleh 1 fitur.
- Fungsi di sini sebaiknya pure (tidak tergantung widget/context).
