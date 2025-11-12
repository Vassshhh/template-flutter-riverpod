📦 Folder: core/services
=====================================

Deskripsi Umum:
-------------------------------------
Folder ini berisi semua layanan (service) global yang tidak spesifik pada fitur tertentu.
Biasanya berupa:
- Pengelolaan storage lokal
- Push Notification
- Logging
- Permission handling
- Navigation (opsional)

Service di sini bersifat reusable dan independen dari fitur apa pun.
Digunakan lintas fitur oleh provider atau class global.

-------------------------------------
Struktur Direkomendasikan:
-------------------------------------
core/services/
 ├─ local_storage_service.dart
 ├─ notification_service.dart
 ├─ logging_service.dart
 └─ navigation_service.dart   (opsional)

-------------------------------------
1️⃣ local_storage_service.dart
-------------------------------------
Tujuan:
Menyimpan dan mengambil data lokal, misalnya menggunakan SharedPreferences atau Hive.

Contoh implementasi:

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  static String? getString(String key) => _prefs.getString(key);

  static Future<void> clear() async => await _prefs.clear();
}

Biasanya diinisialisasi lewat AppInitializer di core/config.

-------------------------------------
2️⃣ notification_service.dart
-------------------------------------
Tujuan:
Menangani push notifikasi dan notifikasi lokal (Firebase Messaging atau Flutter Local Notifications).

Contoh implementasi:

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _fcm = FirebaseMessaging.instance;
  static final _local = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    await _fcm.requestPermission();
    await _local.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
    );
  }

  static Future<void> showLocalNotification(String title, String body) async {
    await _local.show(
      0,
      title,
      body,
      const NotificationDetails(
        android: AndroidNotificationDetails('main_channel', 'Main Channel'),
      ),
    );
  }
}

-------------------------------------
3️⃣ logging_service.dart
-------------------------------------
Tujuan:
Menangani logging global untuk debugging dan error tracing.

Contoh implementasi:

import 'package:logger/logger.dart';

class LoggingService {
  static final _logger = Logger();

  static void info(String message) => _logger.i(message);
  static void error(String message, [Object? error]) => _logger.e(message, error);
  static void warning(String message) => _logger.w(message);
}

-------------------------------------
4️⃣ navigation_service.dart (opsional)
-------------------------------------
Tujuan:
Menyediakan cara untuk melakukan navigasi tanpa BuildContext,
berguna jika ingin navigasi dari background atau dari service lain.

Contoh implementasi:

import 'package:flutter/material.dart';

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static Future<dynamic> pushNamed(String routeName, {Object? arguments}) {
    return navigatorKey.currentState!.pushNamed(routeName, arguments: arguments);
  }

  static void pop() => navigatorKey.currentState!.pop();
}

Untuk mengaktifkannya, pasang navigatorKey pada MaterialApp:

MaterialApp(
  navigatorKey: NavigationService.navigatorKey,
  ...
)

-------------------------------------
Catatan Penting:
-------------------------------------
- Semua class di folder ini harus bersifat global (stateless).
- Tidak boleh mengandung kode UI.
- Dapat dipanggil dari provider global atau fitur mana pun.
- Ideal untuk abstraction layer seperti storage, notifikasi, dan logging.

-------------------------------------
Kesimpulan:
-------------------------------------
Folder core/services adalah kumpulan helper global non-UI untuk tugas umum aplikasi.
Biasanya digunakan bersama provider di core/providers agar service bisa diakses oleh Riverpod.
