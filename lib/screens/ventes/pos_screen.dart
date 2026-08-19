import 'package:flutter/material.dart';
class PosScreen extends StatelessWidget{
  const PosScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ventes'),
      ),
      body: const Center(child: Text('Gestion des ventes',style:TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}