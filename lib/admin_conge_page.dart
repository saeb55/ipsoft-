import 'package:flutter/material.dart';

class AdminCongePage extends StatefulWidget {
  final Function(Map<String, String>) onAccept;

  const AdminCongePage({super.key, required this.onAccept});

  @override
  State<AdminCongePage> createState() => _AdminCongePageState();
}

class _AdminCongePageState extends State<AdminCongePage> {
  List<Map<String, String>> conges = [
    {
      'nom': 'Saeb Mkaddem',
      'debut': '2025-08-01',
      'fin': '2025-08-05',
      'soumis': '2025-07-25',
    },
    {
      'nom': 'Meriem Chekir',
      'debut': '2025-08-10',
      'fin': '2025-08-15',
      'soumis': '2025-07-26',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Congés à valider"),
        backgroundColor: Colors.blue.shade800,
        leading: BackButton(
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: conges.isEmpty
          ? const Center(child: Text("Aucun congé en attente"))
          : ListView.builder(
              itemCount: conges.length,
              itemBuilder: (context, index) {
                final item = conges[index];
                return Card(
                  margin: const EdgeInsets.all(12),
                  child: ListTile(
                    title: Text(item['nom'] ?? ''),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Début : ${item['debut']}"),
                        Text("Fin : ${item['fin']}"),
                        Text("Soumis le : ${item['soumis']}"),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.check_circle, color: Colors.green),
                          onPressed: () {
                            widget.onAccept(item);
                            setState(() {
                              conges.removeAt(index);
                            });
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.cancel, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              conges.removeAt(index);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
