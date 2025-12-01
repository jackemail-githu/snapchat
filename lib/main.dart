import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:snapchat/src/core/theme/app_theme.dart';
import 'package:snapchat/src/features/auth/screen/auth_screen.dart';
import 'package:snapchat/src/features/login/cubit/login_cubit.dart';
import 'package:snapchat/src/features/login/screen/login_screen.dart';

void main() async {
  await GetStorage.init();
  runApp(
    MultiBlocProvider(
      providers: [BlocProvider(create: (context) => LoginCubit())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Snapchat Demo',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: AuthScreen(),
    );
  }
}
