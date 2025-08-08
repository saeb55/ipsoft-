import 'package:flutter/material.dart';

class PointageGestionPageSupervision extends StatefulWidget {
  const PointageGestionPageSupervision({super.key});

  @override
  State<PointageGestionPageSupervision> createState() => _PointageGestionPageState();
}

class _PointageGestionPageState extends State<PointageGestionPageSupervision> {
  // Données initiales
  final List<Map<String, String>> allPointages = [
    {
      'id': '1',
      'employee': 'Saeb Mkaddem',
      'statut': 'En attente',
      'date': '2025-07-20',
      'heure': '08:00',
      'dateDepot': '2025-07-19',
      'motif': 'Arrivée tard',
    },
    {
      'id': '2',
      'employee': 'Meriem Chekir',
      'statut': 'En attente',
      'date': '2025-07-21',
      'heure': '09:15',
      'dateDepot': '2025-07-20',
      'motif': 'Congé maladie',
    },
  ];

  List<Map<String, String>> filteredPointages = [];
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredPointages = List.from(allPointages);
  }

  void _filterPointages() {
    final query = searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        filteredPointages = List.from(allPointages);
      } else {
        filteredPointages = allPointages
            .where((p) => p['employee']!.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  // Accepter : on change le statut en Validé
  void _validatePointage(int index) {
    setState(() {
      filteredPointages[index]['statut'] = 'Validé';
      final id = filteredPointages[index]['id'];
      final allIndex = allPointages.indexWhere((p) => p['id'] == id);
      if (allIndex != -1) {
        allPointages[allIndex]['statut'] = 'Validé';
      }
    });
  }

  // Refuser : on change le statut en Refusé (sans supprimer la ligne)
  void _rejectPointage(int index) {
    setState(() {
      filteredPointages[index]['statut'] = 'Refusé';
      final id = filteredPointages[index]['id'];
      final allIndex = allPointages.indexWhere((p) => p['id'] == id);
      if (allIndex != -1) {
        allPointages[allIndex]['statut'] = 'Refusé';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gérer les pointages'),
        backgroundColor: Colors.blue.shade800,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    decoration: const InputDecoration(
                      labelText: 'Rechercher par employé',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _filterPointages(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _filterPointages,
                  child: const Text('Rechercher'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('ID')),
                    DataColumn(label: Text('Employé')),
                    DataColumn(label: Text('Statut')),
                    DataColumn(label: Text('Date')),
                    DataColumn(label: Text('Heure')),
                    DataColumn(label: Text('Date Dépôt')),
                    DataColumn(label: Text('Motif')),
                    DataColumn(label: Text('Actions')),
                  ],
                  rows: List.generate(filteredPointages.length, (index) {
                    final pointage = filteredPointages[index];
                    return DataRow(
                      cells: [
                        DataCell(Text(pointage['id'] ?? '')),
                        DataCell(Text(pointage['employee'] ?? '')),
                        DataCell(Text(pointage['statut'] ?? '')),
                        DataCell(Text(pointage['date'] ?? '')),
                        DataCell(Text(pointage['heure'] ?? '')),
                        DataCell(Text(pointage['dateDepot'] ?? '')),
                        DataCell(Text(pointage['motif'] ?? '')),
                        DataCell(Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.check, color: Colors.green),
                              tooltip: 'Valider',
                              onPressed: pointage['statut'] == 'Validé'
                                  ? null
                                  : () => _validatePointage(index),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.red),
                              tooltip: 'Refuser',
                              onPressed: pointage['statut'] == 'Refusé'
                                  ? null
                                  : () => _rejectPointage(index),
                            ),
                          ],
                        )),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
