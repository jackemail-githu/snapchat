import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/color/app_colors.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.labelText,
    this.suffix,
    required this.controller,
  });

  final String labelText;
  final Widget? suffix;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(colorScheme: ColorScheme.light(primary: AppColors.blue)),
      child: TextFormField(
        controller: controller,
        cursorColor: AppColors.blue,
        decoration: InputDecoration(
          suffix: suffix,
          labelText: labelText,
          labelStyle: GoogleFonts.poppins(
            color: AppColors.blue,
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
          border: UnderlineInputBorder(),
        ),
      ),
    );
  }
}
