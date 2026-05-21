import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../presentation/onboarding/onboarding_screen.dart';
import '../presentation/splash/splash_screen.dart';

final GoRouter appRouter = GoRouter(

  initialLocation: '/splash',

  routes: [

    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),

    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),

    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
  ],
);

class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
      ),

      body: const Center(
        child: Text("Page Home"),
      ),
    );
  }
}