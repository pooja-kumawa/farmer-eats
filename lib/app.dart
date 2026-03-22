import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/splash/splash_screen.dart';
import 'features/onboarding/bloc/onboarding_bloc.dart';
import 'features/auth/bloc/auth_bloc.dart';
import 'features/auth/repo/auth_repo.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => OnboardingBloc()),

        /// 🔥 ADD THIS (VERY IMPORTANT)
        BlocProvider(
          create: (_) => AuthBloc(AuthRepo()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
      ),
    );
  }
}