import 'package:flutter/material.dart';

import 'core/navigation/app_routes.dart';
import 'core/navigation/route_generator.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const AthlixApp());
}

class AthlixApp extends StatelessWidget {
  const AthlixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Athlix',
      theme: AppTheme.darkTheme,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: RouteGenerator.generateRoute,
    );
  }
}
