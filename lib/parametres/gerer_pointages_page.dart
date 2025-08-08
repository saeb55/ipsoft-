import 'package:flutter/material.dart';

class GererPointagesPage extends StatefulWidget {
  const GererPointagesPage({super.key});

  @override
  State<GererPointagesPage> createState() => _GererPointagesPageState();
}

class _GererPointagesPageState extends State<GererPointagesPage> {
  final List<Map<String, dynamic>> _users = [
    {'matricule': 'EMP001', 'pointe': true},
    {'matricule': 'EMP002', 'pointe': false},
    {'matricule': 'EMP003', 'pointe': true},
    {'matricule': 'EMP004', 'pointe': false},
  ];

  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> filteredUsers = _users
        .where((user) =>
            user['matricule'].toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Gérer les pointages"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Rechercher par matricule',
                border: OutlineInputBorder(),
              ),
              onChanged: (val) {
                setState(() {
                  _searchQuery = val;
                });
              },
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: filteredUsers.length,
                itemBuilder: (context, index) {
                  final user = filteredUsers[index];
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text("Matricule : ${user['matricule']}"),
                      trailing: Switch(
                        value: user['pointe'],
                        onChanged: (val) {
                          setState(() {
                            user['pointe'] = val;
                          });
                        },
                      ),
                      subtitle: Text(user['pointe'] ? "Pointé" : "Non pointé"),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
