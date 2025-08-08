import 'package:flutter/material.dart';

class AdminAutorisationPage extends StatefulWidget {
  final Function(Map<String, String>) onAccept;

  const AdminAutorisationPage({super.key, required this.onAccept});

  @override
  State<AdminAutorisationPage> createState() => _AdminAutorisationPageState();
}

class _AdminAutorisationPageState extends State<AdminAutorisationPage> {
  List<Map<String, String>> autorisations = [
    {
      'nom': 'Saeb Mkaddem',
      'debut': '2025-07-20',
      'fin': '2025-07-21',
      'soumis': '2025-07-19',
    },
    {
      'nom': 'Meriem Chekir',
      'debut': '2025-07-22',
      'fin': '2025-07-23',
      'soumis': '2025-07-20',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Autorisations à valider"),
        backgroundColor: Colors.blue.shade800,
        leading: BackButton(
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: autorisations.isEmpty
          ? const Center(child: Text("Aucune autorisation en attente"))
          : ListView.builder(
              itemCount: autorisations.length,
              itemBuilder: (context, index) {
                final item = autorisations[index];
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
                            // Accepter : on envoie l'élément accepté à la page parent
                            widget.onAccept(item);
                            setState(() {
                              autorisations.removeAt(index);
                            });
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.cancel, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              autorisations.removeAt(index);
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
