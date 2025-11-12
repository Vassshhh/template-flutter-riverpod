📦 Folder: shared
=====================================

📘 Deskripsi:
--------------
Folder `shared` berisi semua komponen, fungsi, atau utilitas *yang bersifat umum* dan bisa digunakan lintas fitur.

Beda dengan `core/`:
- `core/` = berisi konfigurasi dan konstanta global (foundation)
- `shared/` = berisi elemen "reusable" seperti widget, provider umum, dan helper kecil

-----------------------------------------------
📂 Struktur folder yang disarankan:
-----------------------------------------------
shared/
 ┣ 📂 widgets/
 ┣ 📂 providers/
 ┣ 📂 utils/
 ┗ 📂 extensions/

-----------------------------------------------
📂 1️⃣ widgets/
-----------------------------------------------
Berisi kumpulan widget custom yang bisa dipakai di mana pun.
Biasanya widget kecil atau *reusable components* (button, textfield, loader, dsb).

📘 Contoh file:
- `custom_button.dart`
- `loading_indicator.dart`
- `empty_state.dart`

📎 Contoh snippet:
```dart
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const CustomButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
