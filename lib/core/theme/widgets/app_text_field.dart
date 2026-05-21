import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {

  final String label;

  final TextEditingController controller;

  final bool obscureText;

  final TextInputType keyboardType;

  final IconData? prefixIcon;
  final IconData? suffixIcon;

  final String? Function(String?)? validator;

  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {

    return TextFormField(

      controller: controller,

      obscureText: obscureText,

      keyboardType: keyboardType,

      validator: validator,

      decoration: InputDecoration(

        labelText: label,

        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon)
            : null,

        suffixIcon: suffixIcon != null
            ? Icon(suffixIcon)
            : null,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}