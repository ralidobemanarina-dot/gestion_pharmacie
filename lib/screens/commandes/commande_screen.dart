import 'package:flutter/material.dart';
class CommandeScreen extends StatelessWidget{
  const CommandeScreen({super.key});
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: const 
    Text('Commades'),
    ),
    body: const Center(child: Text('Gestion des commandes'),
     ),
   );
    
  }
}
  