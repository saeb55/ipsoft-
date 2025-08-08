import 'package:flutter/material.dart';
import 'admin_autorisation_page.dart';
import 'admin_conge_page.dart';
import 'admin_parametres_page.dart';
import 'pointage_admin_page.dart';
import 'supervision_admin.dart';
import 'login_page.dart';

class AdminHomePage extends StatefulWidget {
  const AdminHomePage({super.key});

  @override
  State<AdminHomePage> createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {
  // Données simulées : listes des autorisations et congés acceptés
  final List<Map<String, String>> autorisationsAcceptees = [
    {'nom': 'Saeb Mkaddem', 'debut': '2025-07-20', 'fin': '2025-07-21'},
  ];

  final List<Map<String, String>> congesAcceptees = [
    {'nom': 'Meriem Chekir', 'debut': '2025-08-10', 'fin': '2025-08-15'},
  ];

  void _navigateTo(BuildContext context, Widget page) {
    Navigator.pop(context); // Fermer le Drawer
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  void _logout(BuildContext context) {
    Navigator.pop(context); // Fermer le Drawer
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  Widget _buildList(String title, List<Map<String, String>> items) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(title,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('Aucun élément'))
                : ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        child: ListTile(
                          title: Text(item['nom'] ?? ''),
                          subtitle:
                              Text("Du ${item['debut']} au ${item['fin']}"),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil Admin'),
        backgroundColor: Colors.blue.shade800,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menu Admin',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Accueil'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.assignment),
              title: const Text('Validation des autorisations'),
              onTap: () => _navigateTo(
                context,
                AdminAutorisationPage(
                  onAccept: (autorisation) {
                    setState(() {
                      autorisationsAcceptees.add(autorisation);
                    });
                  },
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.date_range),
              title: const Text('Validation des congés'),
              onTap: () => _navigateTo(
                context,
                AdminCongePage(
                  onAccept: (conge) {
                    setState(() {
                      congesAcceptees.add(conge);
                    });
                  },
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.visibility),
              title: const Text('Supervision'),
              onTap: () => _navigateTo(context, const SupervisionAdmin()),
            ),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text('Pointage'),
              onTap: () => _navigateTo(context, const PointageGestionPage()),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Paramètres'),
              onTap: () => _navigateTo(context, const AdminParametresPage()),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Déconnexion'),
              onTap: () => _logout(context),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          _buildList("Autorisations acceptées", autorisationsAcceptees),
          _buildList("Congés acceptés", congesAcceptees),
        ],
      ),
    );
  }
}
