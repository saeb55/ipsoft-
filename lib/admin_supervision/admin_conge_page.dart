import 'package:flutter/material.dart';

class AdminCongePage extends StatefulWidget {
  const AdminCongePage({super.key});

  @override
  State<AdminCongePage> createState() => _AdminCongePageState();
}

class _AdminCongePageState extends State<AdminCongePage> {
  String searchQuery = '';
  DateTime? dateDebut;
  DateTime? dateFin;
  String? selectedEtat;
  String? selectedDepartement;
  String? selectedEmployee;

  List<Map<String, String>> data = [
    {
      'id': '1',
      'employee': 'Ahmed',
      'solde': '15',
      'soldeMaladie': '10',
      'dateDepot': '2025-07-01',
      'dateDebut': '2025-07-05',
      'dateFin': '2025-07-10',
      'statut': 'Validé',
      'motif': 'Vacances',
      'nbJours': '5'
    },
    // Ajoute d'autres exemples si nécessaire
  ];

  List<String> etats = ['Validé', 'Refusé', 'En attente', 'Annulé'];
  List<String> departements = ['IT', 'RH', 'Finance'];
  List<String> employees = ['Ahmed', 'Sara', 'Mohamed', 'Lina', 'Ali'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste des Congés')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Zone de recherche
            TextField(
              decoration: const InputDecoration(
                labelText: 'Rechercher',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => searchQuery = value),
            ),
            const SizedBox(height: 20),

            // Tableau
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('ID')),
                    DataColumn(label: Text('Employé')),
                    DataColumn(label: Text('Solde')),
                    DataColumn(label: Text('Solde Maladie')),
                    DataColumn(label: Text('Date Dépôt')),
                    DataColumn(label: Text('Date Début')),
                    DataColumn(label: Text('Date Fin')),
                    DataColumn(label: Text('Statut')),
                    DataColumn(label: Text('Motif')),
                    DataColumn(label: Text('Nb Jours')),
                  ],
                  rows: data
                      .where((row) => row['employee']!
                          .toLowerCase()
                          .contains(searchQuery.toLowerCase()))
                      .map(
                        (row) => DataRow(
                          cells: [
                            DataCell(Text(row['id'] ?? '')),
                            DataCell(Text(row['employee'] ?? '')),
                            DataCell(Text(row['solde'] ?? '')),
                            DataCell(Text(row['soldeMaladie'] ?? '')),
                            DataCell(Text(row['dateDepot'] ?? '')),
                            DataCell(Text(row['dateDebut'] ?? '')),
                            DataCell(Text(row['dateFin'] ?? '')),
                            DataCell(Text(row['statut'] ?? '')),
                            DataCell(Text(row['motif'] ?? '')),
                            DataCell(Text(row['nbJours'] ?? '')),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Rapport Congé
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Rapport Congé', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _buildDatePicker(
                    context,
                    label: 'Date début',
                    selectedDate: dateDebut,
                    onDateSelected: (date) => setState(() => dateDebut = date),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildDatePicker(
                    context,
                    label: 'Date fin',
                    selectedDate: dateFin,
                    onDateSelected: (date) => setState(() => dateFin = date),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _buildDropdown(
                    label: 'État',
                    value: selectedEtat,
                    items: etats,
                    onChanged: (val) => setState(() => selectedEtat = val),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildDropdown(
                    label: 'Département',
                    value: selectedDepartement,
                    items: departements,
                    onChanged: (val) => setState(() => selectedDepartement = val),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildDropdown(
                    label: 'Employé',
                    value: selectedEmployee,
                    items: employees,
                    onChanged: (val) => setState(() => selectedEmployee = val),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Action d'importation
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Rapport importé')),
                  );
                },
                icon: const Icon(Icons.file_download),
                label: const Text('Importer'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDatePicker(BuildContext context,
      {required String label,
      DateTime? selectedDate,
      required ValueChanged<DateTime> onDateSelected}) {
    return InkWell(
      onTap: () async {
        final DateTime? picked = await showDatePicker(
          context: context,
          initialDate: selectedDate ?? DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );
        if (picked != null) onDateSelected(picked);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        child: Text(selectedDate != null
            ? '${selectedDate.toLocal()}'.split(' ')[0]
            : 'Sélectionner'),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
