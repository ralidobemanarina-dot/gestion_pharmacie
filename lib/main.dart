import 'package:flutter/material.dart';
import 'screens/dashboard/dashboard_screen.dart';

void main() {
  runApp(const PharmaGestApp());
}

class PharmaGestApp extends StatelessWidget {
  const PharmaGestApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestionnaire de Pharmacie 💊',
      theme: ThemeData(useMaterial3: true,),
      home: const DashboardScreen(),
    );
  }
}
        