import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../color/app_colors.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.onPressed,
    this.hPadding = 39,
    this.vPadding = 6,
    this.isBlue,
    required this.text,
  });

  final VoidCallback onPressed;
  final double hPadding;
  final double vPadding;
  final bool? isBlue;
  final String text;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(
          isBlue == true ? AppColors.blue : AppColors.white,
        ),
        elevation: WidgetStatePropertyAll(0),
        padding: WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: hPadding, vertical: vPadding),
        ),
      ),
      child: Text(
        text,
        style: GoogleFonts.roboto(
          color: isBlue == true ? AppColors.white : AppColors.black,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
