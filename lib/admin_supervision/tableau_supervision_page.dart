import 'package:flutter/material.dart';

class TableauSupervisionPage extends StatelessWidget {
  const TableauSupervisionPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Données fictives pour le tableau
    final List<Map<String, String>> data = [
      {
        'employe': 'Ahmed M.',
        'matricule': 'EMP001',
        'departement': 'Informatique',
        'role': 'Développeur',
        'etat': 'Présent',
        'duree': '8h',
        'pause_planifie': '30min',
        'pause_non_planifie': '15min',
        'pause_dej': '1h',
        'heure_logue': '6h15',
      },
      {
        'employe': 'Sara B.',
        'matricule': 'EMP002',
        'departement': 'RH',
        'role': 'Responsable',
        'etat': 'Absent',
        'duree': '-',
        'pause_planifie': '-',
        'pause_non_planifie': '-',
        'pause_dej': '-',
        'heure_logue': '0h',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tableau de Supervision'),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columnSpacing: 20,
          columns: const [
            DataColumn(label: Text('Employé')),
            DataColumn(label: Text('Matricule')),
            DataColumn(label: Text('Département')),
            DataColumn(label: Text('Rôle')),
            DataColumn(label: Text('État')),
            DataColumn(label: Text('Durée')),
            DataColumn(label: Text('Pause Planifiée')),
            DataColumn(label: Text('Pause Non Planifiée')),
            DataColumn(label: Text('Pause Déj.')),
            DataColumn(label: Text('Heures Loguées')),
          ],
          rows: data.map((entry) {
            return DataRow(
              cells: [
                DataCell(Text(entry['employe'] ?? '')),
                DataCell(Text(entry['matricule'] ?? '')),
                DataCell(Text(entry['departement'] ?? '')),
                DataCell(Text(entry['role'] ?? '')),
                DataCell(Text(entry['etat'] ?? '')),
                DataCell(Text(entry['duree'] ?? '')),
                DataCell(Text(entry['pause_planifie'] ?? '')),
                DataCell(Text(entry['pause_non_planifie'] ?? '')),
                DataCell(Text(entry['pause_dej'] ?? '')),
                DataCell(Text(entry['heure_logue'] ?? '')),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
