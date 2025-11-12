📦 Folder: routes
=====================================

📘 Deskripsi:
--------------
Folder `routes` berisi seluruh pengaturan navigasi (rute) aplikasi Flutter.
Tujuannya agar navigasi antar halaman (page/screen) rapi, mudah di-maintain, dan terpusat.

Alih-alih memanggil `Navigator.push()` langsung di tiap halaman,
semua rute didefinisikan di satu tempat agar tidak duplikatif dan mudah dikelola.

-----------------------------------------------
📂 Struktur folder yang disarankan:
-----------------------------------------------
routes/
 ┣ 📜 app_router.dart
 ┣ 📜 route_names.dart
 ┗ 📜 route_observer.dart (opsional)

-----------------------------------------------
📘 Penjelasan file:
-----------------------------------------------

1️⃣ app_router.dart
-------------------
File utama yang mendefinisikan daftar rute (route list) dan logika navigasi.
Bisa pakai `MaterialPageRoute`, `GoRouter`, atau `auto_route` tergantung gaya project.

📎 Contoh (pakai Navigator bawaan):
```dart
import 'package:flutter/material.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/home/presentation/pages/home_page.dart';
import 'route_names.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case RouteNames.home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('404 - Page not found')),
          ),
        );
    }
  }
}
