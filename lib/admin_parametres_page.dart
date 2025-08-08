import 'package:flutter/material.dart';

// Importer les pages futures
import 'parametres/ajouter_user_page.dart';
import 'parametres/modifier_user_page.dart';
import 'parametres/gerer_pointages_page.dart';

class AdminParametresPage extends StatelessWidget {
  const AdminParametresPage({super.key});

  void _navigateTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres Admin'),
        backgroundColor: Colors.blue.shade800,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildCard(
            context,
            title: 'Ajouter utilisateur',
            icon: Icons.person_add,
            page: const AjouterUserPage(),
          ),
          _buildCard(
            context,
            title: 'Modifier utilisateur',
            icon: Icons.edit,
            page: const ModifierUserPage(),
          ),
          _buildCard(
            context,
            title: 'Gérer les pointages',
            icon: Icons.access_time,
            page: const GererPointagesPage(),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context,
      {required String title, required IconData icon, required Widget page}) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => _navigateTo(context, page),
      ),
    );
  }
}
