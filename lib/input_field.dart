import 'package:flutter/material.dart';

import 'app_colors.dart';

class InputField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final IconData icon;

  const InputField({
    required this.hint,
    required this.controller,
    required this.icon,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: AppColors.navy),
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFF718096)),
          filled: true,
          fillColor: AppColors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppColors.gray),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppColors.gray),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppColors.blue, width: 2),
          ),
        ),
      ),
    );
  }
}
