📦 Folder: core/config
=====================================

📘 DESKRIPSI UMUM
-------------------------------------
Folder `config` berfungsi sebagai pusat pengaturan environment aplikasi.
Semua variabel yang mungkin berbeda antar build (development, staging, production)
disimpan di sini agar pengelolaannya konsisten dan mudah diubah tanpa sentuh logic lain.

Dengan kata lain:
➡️ `config/` = tempat semua “aturan global” dan environment setting aplikasi.

-------------------------------------
📂 STRUKTUR DIREKOMENDASI
-------------------------------------
core/config/
 ┣ env_config.dart
 ┣ flavor_config.dart
 ┗ app_initializer.dart

-------------------------------------
📁 env_config.dart
-------------------------------------
Menentukan konfigurasi berdasarkan environment (dev, staging, prod).

Contoh isi:
```dart
class EnvConfig {
  final String baseUrl;
  final bool enableLogging;
  final String appName;

  EnvConfig({
    required this.baseUrl,
    required this.enableLogging,
    required this.appName,
  });

  static EnvConfig dev() => EnvConfig(
        baseUrl: "https://api-dev.example.com",
        enableLogging: true,
        appName: "KedaiMaster (Dev)",
      );

  static EnvConfig prod() => EnvConfig(
        baseUrl: "https://api.example.com",
        enableLogging: false,
        appName: "KedaiMaster",
      );
}
