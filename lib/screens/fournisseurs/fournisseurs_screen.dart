import 'package:flutter/material.dart';
class FournisseursScreen extends StatelessWidget{
  const FournisseursScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fournisseur'),
      ),
      body: const Center(
        child: Text('Gestion des fournisseurs',
        style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}