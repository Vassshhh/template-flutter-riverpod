import 'package:flutter_riverpod/flutter_riverpod.dart';

// Provider biasa (nilai tunggal)
final appNameProvider = Provider<String>((ref) {
  return 'Flutter Riverpod Clean';
});

// StateProvider (bisa ubah nilai)
final counterProvider = StateProvider<int>((ref) => 0);
