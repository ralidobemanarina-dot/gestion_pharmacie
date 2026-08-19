import 'package:flutter/material.dart';
class RapportScreen extends StatelessWidget{
  const 
  RapportScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title: const Text('Rapports'),
      ),
      body: const Center(child: Text('Rapports', style: TextStyle(fontSize: 24),
       ),
     ),
    );

  }
}
 