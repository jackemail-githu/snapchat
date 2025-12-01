import 'package:flutter/material.dart';

class SignupNameScreen extends StatelessWidget {
  const SignupNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: SvgPicture.asset(Assets.icons.chevronLeft),
        ),
      ),
      body: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          print(state);
          if (state is LoginSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: AppColors.blue,
                content: Text("Muvafaqqiyatli"),
              ),
            );
          }
          if (state is LoginErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(backgroundColor: Colors.red, content: Text("Error")),
            );
          }
        },
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Column(
              children: [
                const SizedBox(height: 100),
                Text(
                  "Log In",
                  style: GoogleFonts.roboto(
                    fontSize: 35,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                CustomTextField(
                  labelText: "USERNAME OR EMAIL",
                  controller: usernameController,
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  labelText: "PASSWORD",
                  controller: passwordController,
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Forgot Your Password?",
                    style: GoogleFonts.roboto(
                      color: AppColors.blue,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 20),
        child: AppButton(
          onPressed: () {
            context.read<LoginCubit>().login(
              username: usernameController.text,
              password: passwordController.text,
            );
          },
          text: "Log In",
          hPadding: 75,
          vPadding: 10,
          isBlue: true,
        ),
      ),
    );
  }
}
