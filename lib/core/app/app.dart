import 'package:diamond_hands_machine_test/core/app/router/app_router.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Stock Watchlist',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
    );
  }
}
