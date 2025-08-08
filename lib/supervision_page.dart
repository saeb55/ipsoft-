import 'package:flutter/material.dart';

class SupervisionPage extends StatelessWidget {
  const SupervisionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Supervision')),
      body: const Center(child: Text('Supervision Page')),
    );
  }
}