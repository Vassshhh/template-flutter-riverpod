📦 Folder: core/errors
========================================

📘 Deskripsi Umum:
----------------------------------------
Folder ini digunakan untuk mengatur sistem penanganan error secara terstruktur di seluruh aplikasi.
Tujuannya agar error yang muncul dari berbagai lapisan (data, domain, UI) bisa ditangani dengan cara yang konsisten.

Pendekatan yang digunakan mengikuti konsep Clean Architecture:
- Layer Data akan melempar Exception
- Layer Domain akan mengubah Exception menjadi Failure
- Layer UI akan menerima Failure, kemudian menampilkan pesan error yang sesuai ke pengguna

Dengan pendekatan ini, error handling menjadi lebih mudah dikelola, bisa diuji (testable), dan konsisten.

----------------------------------------
📂 Struktur Folder Direkomendasikan:
----------------------------------------
core/errors/
 ┣ exceptions.dart     → Kumpulan class Exception (kesalahan mentah dari data layer)
 ┣ failure.dart        → Model Failure (representasi error yang dikirim ke domain/UI)
 ┗ error_mapper.dart   → Fungsi helper yang mengubah Exception menjadi Failure

----------------------------------------
🧱 1️⃣ exceptions.dart
----------------------------------------
Tujuan:
Mendefinisikan semua kemungkinan Exception yang bisa terjadi di data layer.

Exception = error teknis yang terjadi saat runtime (misalnya koneksi gagal, parsing JSON error, atau cache rusak).

Ciri-ciri:
- Digunakan hanya di layer data
- Biasanya dilempar oleh repository atau data source
- Tidak ditampilkan langsung ke user

Contoh kode:

class ServerException implements Exception {
  final String message;
  final int? statusCode;
  ServerException(this.message, {this.statusCode});
}

class CacheException implements Exception {
  final String message;
  CacheException(this.message);
}

class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);
}

class UnauthorizedException implements Exception {
  final String message;
  UnauthorizedException(this.message);
}

----------------------------------------
💡 Penjelasan Tambahan:
----------------------------------------
- ServerException → Terjadi ketika server merespon dengan error 500, 404, dsb.
- CacheException → Terjadi ketika data lokal tidak ditemukan atau gagal dibaca.
- NetworkException → Terjadi ketika tidak ada koneksi internet.
- UnauthorizedException → Terjadi ketika user tidak memiliki izin atau token expired.

----------------------------------------
🧩 2️⃣ failure.dart
----------------------------------------
Tujuan:
Menyediakan model untuk merepresentasikan error pada domain layer.
Failure adalah bentuk error yang sudah disederhanakan agar bisa dipahami oleh UI.

Ciri-ciri:
- Digunakan di domain dan UI layer
- Biasanya tidak berhubungan langsung dengan detail teknis error
- Memiliki pesan user-friendly

Contoh kode:

class Failure {
  final String message;
  final int? code;

  const Failure(this.message, {this.code});
}

class ServerFailure extends Failure {
  const ServerFailure(String message, {int? code})
      : super(message, code: code);
}

class CacheFailure extends Failure {
  const CacheFailure(String message) : super(message);
}

class NetworkFailure extends Failure {
  const NetworkFailure(String message) : super(message);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure(String message) : super(message);
}

----------------------------------------
💡 Penjelasan Tambahan:
----------------------------------------
Failure digunakan untuk "mengkomunikasikan" error ke UI.
Misalnya:
- ServerFailure("Terjadi kesalahan di server")
- NetworkFailure("Tidak ada koneksi internet")
- UnauthorizedFailure("Sesi Anda telah habis, silakan login kembali")

----------------------------------------
🔄 3️⃣ error_mapper.dart
----------------------------------------
Tujuan:
Menjadi jembatan antara Exception dan Failure.
Fungsi utama file ini adalah mengonversi Exception (yang berasal dari data layer)
menjadi Failure (yang akan dikirim ke UI).

Contoh implementasi:

import 'exceptions.dart';
import 'failure.dart';

Failure mapExceptionToFailure(Exception e) {
  if (e is ServerException) {
    return ServerFailure(e.message, code: e.statusCode);
  } else if (e is CacheException) {
    return CacheFailure(e.message);
  } else if (e is NetworkException) {
    return NetworkFailure(e.message);
  } else if (e is UnauthorizedException) {
    return UnauthorizedFailure(e.message);
  } else {
    return Failure("Terjadi kesalahan yang tidak diketahui");
  }
}

----------------------------------------
💡 Cara Kerja Lengkap:
----------------------------------------
Contoh alur ketika API gagal:

1. Data Layer:
   - Saat repository memanggil API dan gagal, dia akan throw ServerException("Internal Server Error").

2. Domain Layer:
   - Catch Exception dari data layer
   - Ubah menjadi Failure menggunakan error_mapper.dart

     Contoh:
     try {
       final result = await repository.getUserData();
       return Right(result);
     } catch (e) {
       return Left(mapExceptionToFailure(e as Exception));
     }

3. UI Layer:
   - Menerima Failure
   - Menampilkan pesan error ke user (misalnya lewat SnackBar atau Dialog)

----------------------------------------
📋 Catatan Penting:
----------------------------------------
1. Jangan menampilkan Exception langsung ke UI. 
   Selalu konversi menjadi Failure.

2. Semua Exception sebaiknya memiliki pesan (message) yang informatif 
   agar mudah dilacak saat debugging.

3. Error mapper membantu menjaga agar domain dan UI tidak tahu 
   detail teknis error yang terjadi di data layer.

4. Jika ingin menambah jenis error baru (misalnya ValidationFailure),
   cukup tambahkan Exception dan Failure baru, lalu daftarkan di error_mapper.dart.

----------------------------------------
✅ Kesimpulan:
----------------------------------------
Folder core/errors adalah pusat sistem error handling aplikasi.
Dengan pendekatan Exception → Failure, developer bisa menjaga agar penanganan error:
- Konsisten di semua layer
- Mudah diuji
- Mudah dikembangkan
- Aman untuk ditampilkan ke user

----------------------------------------
📎 Contoh Alur Lengkap:
----------------------------------------
API error 500 → lempar ServerException
ServerException → dikonversi oleh error_mapper menjadi ServerFailure
ServerFailure → ditampilkan di UI lewat provider (misalnya "Server sedang bermasalah, coba lagi nanti")
