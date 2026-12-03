import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<bool> showConfirmDialog({
  required String title,
  required String message,
  String confirmLabel = 'Hapus',
  Color confirmColor = Colors.redAccent,
}) async {
  final hasil = await Get.dialog<bool>(
    AlertDialog(
      backgroundColor: const Color(0xFF3A3A3A),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      content: Text(message, style: const TextStyle(color: Colors.white70)),
      actions: [
        TextButton(
          onPressed: () => Get.back(result: false),
          child: const Text('Batal'),
        ),
        TextButton(
          onPressed: () => Get.back(result: true),
          child: Text(confirmLabel, style: TextStyle(color: confirmColor)),
        ),
      ],
    ),
  );

  return hasil ?? false;
}
