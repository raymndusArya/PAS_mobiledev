import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextfield extends StatelessWidget {
  final String myHint;
  final String initialValue;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final bool isPassword;
  final bool isNumber;

  // true = tampilan gelap seperti desain (label naik saat fokus)
  final bool isDark;

  const CustomTextfield({
    super.key,
    required this.myHint,
    this.controller,
    this.onChanged,
    this.initialValue = '',
    this.isPassword = false,
    this.isNumber = false,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      initialValue: controller == null ? initialValue : null,
      onChanged: onChanged,
      obscureText: isPassword,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      inputFormatters: isNumber ? [FilteringTextInputFormatter.digitsOnly] : [],
      style: isDark ? const TextStyle(color: Colors.white, fontSize: 18) : null,
      decoration: InputDecoration(
        hintText: isDark ? null : myHint,
        labelText: isDark ? myHint : null,
        labelStyle: const TextStyle(color: Color(0xFF8E8E93)),
        filled: true,
        fillColor: isDark ? const Color(0xFF0C0C0C) : Colors.grey.shade100,
        contentPadding: EdgeInsets.symmetric(
          horizontal: isDark ? 24 : 16,
          vertical: isDark ? 22 : 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isDark ? 24 : 12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isDark ? 24 : 12),
          borderSide: isDark
              ? const BorderSide(color: Color(0xFF2C2C2E), width: 2)
              : BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isDark ? 24 : 12),
          borderSide: BorderSide(
            color: isDark ? const Color(0xFF0A6CFF) : Colors.indigo,
            width: 2,
          ),
        ),
      ),
    );
  }
}
