import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class AnimatedTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText; // use hintText instead of labelText
  final int delay;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;

  const AnimatedTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.delay = 0,
    this.keyboardType,
    this.obscureText = false,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [
        FadeEffect(
          duration: const Duration(milliseconds: 500),
          delay: Duration(milliseconds: delay),
        ),
      ],
      child: Material(
        color: Colors.transparent,
        child: TextFormField(
          controller: controller,
          style: const TextStyle(color: AppColors.textPrimary),
          keyboardType: keyboardType,
          obscureText: obscureText,
          validator: validator,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(color: AppColors.textSecondary),
            // Prevent label floating: we are not using labelText anymore
            floatingLabelBehavior: FloatingLabelBehavior.never,
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
            errorStyle: const TextStyle(color: Colors.red),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.blue, width: 1.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFE0E3E7)),
            ),
          ),
        ),
      ),
    );
  }
}
