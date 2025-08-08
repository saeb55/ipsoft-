import 'package:flutter/material.dart';

class PointageGestionPage extends StatefulWidget {
  const PointageGestionPage({super.key});

  @override
  State<PointageGestionPage> createState() => _PointageGestionPageState();
}

class _PointageGestionPageState extends State<PointageGestionPage> {
  final List<Map<String, String>> allPointages = [
    {
      'id': '1',
      'matricule': 'EMP001',
      'statut': 'En attente', // statut actuel
    },
    {
      'id': '2',
      'matricule': 'EMP002',
      'statut': 'En attente',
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
            .where((p) => p['matricule']!.toLowerCase().contains(query))
            .toList();
      }
    });
  }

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
            // Recherche
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    decoration: const InputDecoration(
                      labelText: 'Rechercher par matricule',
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

            // Tableau simplifié avec seulement Matricule et Pointé ou Non
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('Matricule')),
                    DataColumn(label: Text('Pointé ?')),
                    DataColumn(label: Text('Actions')),
                  ],
                  rows: List.generate(filteredPointages.length, (index) {
                    final pointage = filteredPointages[index];
                    final statut = pointage['statut'] ?? 'En attente';
                    final isValide = statut == 'Validé';
                    final isRefuse = statut == 'Refusé';

                    return DataRow(
                      cells: [
                        DataCell(Text(pointage['matricule'] ?? '')),
                        DataCell(Text(isValide
                            ? 'Oui'
                            : isRefuse
                                ? 'Non'
                                : 'En attente')),
                        DataCell(Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.check, color: Colors.green),
                              tooltip: 'Valider',
                              onPressed: isValide ? null : () => _validatePointage(index),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.red),
                              tooltip: 'Refuser',
                              onPressed: isRefuse ? null : () => _rejectPointage(index),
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
