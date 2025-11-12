📦 Folder: features
=============================

📘 Deskripsi:
--------------
Folder `features` berisi *setiap fitur utama aplikasi* (contoh: Auth, Home, Profile, Order, dsb).
Setiap fitur berdiri sendiri dan mengikuti pola **Clean Architecture**:
- data/
- domain/
- presentation/

Dengan pola ini, tiap fitur menjadi modular (bisa dikembangkan, dihapus, atau diuji terpisah).

📂 Contoh struktur:
-------------------
features/
 ┣ 📂 auth/
 │   ┣ 📂 data/
 │   ┣ 📂 domain/
 │   ┗ 📂 presentation/
 ┣ 📂 home/
 │   ┣ 📂 data/
 │   ┣ 📂 domain/
 │   ┗ 📂 presentation/
 ┗ 📂 profile/
     ┣ 📂 data/
     ┣ 📂 domain/
     ┗ 📂 presentation/

-----------------------------------------------
⚙️ Penjelasan Layer:
-----------------------------------------------

1️⃣ data/
---------
➡ Layer paling bawah.  
➡ Bertanggung jawab mengakses data dari API, database, atau local storage.

📂 Isi umum:
- `models/` → representasi data mentah dari API (biasanya `fromJson` / `toJson`)
- `datasources/` → tempat pemanggilan API / database
- `repositories_impl/` → implementasi repository (menggunakan data source)
- `mappers/` → mengubah model mentah ke entity domain

Contoh alur:
API → datasource → model → mapper → repository_impl


-----------------------------------------------

2️⃣ domain/
-----------
➡ Layer bisnis / logika inti aplikasi.  
➡ Tidak tahu dari mana data berasal, hanya menerima “contract” (interface repository).

📂 Isi umum:
- `entities/` → class murni yang mewakili data di level bisnis
- `repositories/` → abstract repository (interface)
- `usecases/` → logika bisnis (misal: LoginUser, GetUserProfile)

Contoh alur:
repository (abstract) ← usecase ← controller (UI)

Kelebihan:  
- Bisa ganti sumber data (API → lokal) tanpa ubah kode domain.
- Sangat mudah di-test karena gak tergantung framework.

-----------------------------------------------

3️⃣ presentation/
-----------------
➡ Layer teratas yang berhubungan langsung dengan UI Flutter.  
➡ Menggunakan provider (Riverpod) untuk state management.

📂 Isi umum:
- `controllers/` → StateNotifier, Notifier, atau provider Riverpod
- `pages/` → Widget layar utama (misal: login_page.dart)
- `widgets/` → Komponen UI kecil reusable (misal: login_form.dart)
- `states/` → State class (misal: AuthState, LoadingState)

Contoh alur:
UI (page) → controller (StateNotifier) → usecase → repository → datasource → API

🎯 Tujuan Struktur Ini:
------------------------
✅ Kode bersih dan mudah dikembangkan  
✅ Fitur bisa dipisahkan tanpa ganggu fitur lain  
✅ Bisa di-test secara independen  
✅ Tidak ada dependensi UI langsung di logika bisnis  

-----------------------------------------------

🧱 Prinsip Penting:
-------------------
- Tiap fitur berdiri sendiri (modular)
- Folder `core/` hanya dipakai untuk shared logic
- Jangan import antar fitur (misal: `home` gak boleh import `auth`)
- Setiap fitur punya arus data lengkap dari UI sampai data

-----------------------------------------------

🧩 Analogi Sederhana:
----------------------
- **data/** = “Dapur” → tempat bahan mentah (API, JSON)
- **domain/** = “Koki” → yang ngatur resep dan cara masak
- **presentation/** = “Pelayan” → yang nyajiin hasil ke pelanggan (UI)

-----------------------------------------------

💡 Best Practice:
-----------------
✅ Setiap fitur minimal punya ketiga layer (data/domain/presentation)  
✅ Gunakan nama folder lower_case (misal: `get_user_usecase.dart`)  
✅ Gunakan Riverpod di `presentation/controllers` untuk state management  
✅ Hindari logika berat di UI (pindahkan ke usecase atau controller)