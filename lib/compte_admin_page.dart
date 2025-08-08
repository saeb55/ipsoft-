import 'package:flutter/material.dart';

class CompteAdminPage extends StatelessWidget {
  const CompteAdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gérer les comptes')),
      body: const Center(child: Text('Page Gérer les comptes')),
    );
  }
}
