import 'package:flutter/material.dart';

class AdminAutorisationPage extends StatefulWidget {
  const AdminAutorisationPage({super.key});

  @override
  State<AdminAutorisationPage> createState() => _AdminAutorisationPageState();
}

class _AdminAutorisationPageState extends State<AdminAutorisationPage> {
  String searchQuery = '';
  String? selectedEtat;
  String? selectedDepartement;
  String? selectedEmploye;
  DateTime? dateDebut;
  DateTime? dateFin;

  final List<Map<String, String>> autorisations = [
    {
      'id': 'A001',
      'employee': 'Ali Ben Salah',
      'dateAutorisation': '2025-06-01',
      'dateDepot': '2025-05-30',
      'dateDebut': '2025-06-05',
      'dateFin': '2025-06-06',
    },
    {
      'id': 'A002',
      'employee': 'Sonia Trabelsi',
      'dateAutorisation': '2025-06-03',
      'dateDepot': '2025-06-01',
      'dateDebut': '2025-06-07',
      'dateFin': '2025-06-08',
    },
    // Ajoutez d'autres exemples ici
  ];

  List<String> etats = ['Validée', 'Refusée', 'En attente', 'Annulée'];
  List<String> departements = ['RH', 'IT', 'Production'];
  List<String> employes = ['Ali Ben Salah', 'Sonia Trabelsi', 'Ahmed Mansour', 'Leila Mhiri', 'Youssef Dali'];

  @override
  Widget build(BuildContext context) {
    final filtered = autorisations.where((entry) {
      return entry['employee']!.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des Autorisations'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Zone de recherche
            TextField(
              decoration: const InputDecoration(
                labelText: 'Rechercher un employé',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => searchQuery = value),
            ),
            const SizedBox(height: 16),

            // Tableau
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('ID')),
                    DataColumn(label: Text('Employé')),
                    DataColumn(label: Text("Date d'Autorisation")),
                    DataColumn(label: Text('Date Dépôt')),
                    DataColumn(label: Text('Date Début')),
                    DataColumn(label: Text('Date Fin')),
                  ],
                  rows: filtered.map((e) {
                    return DataRow(cells: [
                      DataCell(Text(e['id']!)),
                      DataCell(Text(e['employee']!)),
                      DataCell(Text(e['dateAutorisation']!)),
                      DataCell(Text(e['dateDepot']!)),
                      DataCell(Text(e['dateDebut']!)),
                      DataCell(Text(e['dateFin']!)),
                    ]);
                  }).toList(),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Rapport
            const Divider(),
            const Text("Zone de Rapport", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: _buildDatePicker(
                    label: "Date Début",
                    selectedDate: dateDebut,
                    onChanged: (date) => setState(() => dateDebut = date),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildDatePicker(
                    label: "Date Fin",
                    selectedDate: dateFin,
                    onChanged: (date) => setState(() => dateFin = date),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(child: _buildDropdown("État", etats, selectedEtat, (val) => setState(() => selectedEtat = val))),
                const SizedBox(width: 10),
                Expanded(child: _buildDropdown("Département", departements, selectedDepartement, (val) => setState(() => selectedDepartement = val))),
                const SizedBox(width: 10),
                Expanded(child: _buildDropdown("Employé", employes, selectedEmploye, (val) => setState(() => selectedEmploye = val))),
              ],
            ),
            const SizedBox(height: 15),

            ElevatedButton.icon(
              onPressed: () {
                // Logique d'importation du rapport ici
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text("Importation du rapport en cours..."),
                ));
              },
              icon: const Icon(Icons.file_download),
              label: const Text("Importer"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDatePicker({
    required String label,
    required DateTime? selectedDate,
    required ValueChanged<DateTime> onChanged,
  }) {
    return InkWell(
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: selectedDate ?? DateTime.now(),
          firstDate: DateTime(2020),
          lastDate: DateTime(2030),
        );
        if (date != null) onChanged(date);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        child: Text(
          selectedDate != null ? selectedDate.toLocal().toString().split(' ')[0] : 'Sélectionner',
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> items, String? selected, ValueChanged<String?> onChanged) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      value: selected,
      onChanged: onChanged,
      items: items.map((val) => DropdownMenuItem(value: val, child: Text(val))).toList(),
    );
  }
}
