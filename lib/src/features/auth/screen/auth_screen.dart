import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:snapchat/src/core/color/app_colors.dart';
import 'package:snapchat/src/core/gen/assets.gen.dart';
import 'package:snapchat/src/features/login/screen/login_screen.dart';
import '../../../core/widget/app_button.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(child: SvgPicture.asset(Assets.icons.logo)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
              text: 'Log In',
            ),
            const SizedBox(width: 14),
            AppButton(onPressed: () {}, text: 'Sign Up', isBlue: true),
          ],
        ),
      ),
    );
  }
}
