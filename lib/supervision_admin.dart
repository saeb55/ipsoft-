import 'package:flutter/material.dart';

import 'admin_supervision/admin_autorisation_page.dart';
import 'admin_supervision/admin_conge_page.dart';
import 'admin_supervision/pointage_admin_supervision.dart';
import 'admin_supervision/tableau_supervision_page.dart';

class SupervisionAdmin extends StatelessWidget {
  const SupervisionAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supervision Admin'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildCard(
            context,
            title: 'Tableau de Supervision',
            icon: Icons.dashboard,
            page: const TableauSupervisionPage(),
          ),
          _buildCard(
            context,
            title: 'Liste des Congés',
            icon: Icons.beach_access,
            page: const AdminCongePage(),
          ),
          _buildCard(
            context,
            title: 'Liste des Autorisations',
            icon: Icons.lock_clock,
            page: const AdminAutorisationPage(),
          ),
          _buildCard(
            context,
            title: 'Demandes de Pointage',
            icon: Icons.access_time_filled,
            page: const PointageGestionPageSupervision(),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context,
      {required String title,
      required IconData icon,
      required Widget page}) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }
}
