import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AutorisationPage extends StatefulWidget {
  const AutorisationPage({super.key});

  @override
  State<AutorisationPage> createState() => _AutorisationPageState();
}

class _AutorisationPageState extends State<AutorisationPage> {
  String selectedMotif = 'Motif 1';
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  final TextEditingController commentController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> autorisations = [
    {
      'motif': 'Motif 1',
      'debut': '08:00',
      'fin': '10:00',
      'commentaire': 'RDV médical'
    }
  ];

  void pickStartTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) setState(() => startTime = picked);
  }

  void pickEndTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) setState(() => endTime = picked);
  }

  void addAutorisation() {
    if (startTime != null && endTime != null && commentController.text.isNotEmpty) {
      setState(() {
        autorisations.add({
          'motif': selectedMotif,
          'debut': startTime!.format(context),
          'fin': endTime!.format(context),
          'commentaire': commentController.text,
        });
        commentController.clear();
        startTime = null;
        endTime = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final String date = DateFormat('yyyy-MM-dd').format(DateTime.now());

    const primaryColor = Color(0xFF1565C0); // Bleu IPSoft
    const bgColor = Color(0xFFF5F7FB);      // Fond clair

    return Scaffold(
      appBar: AppBar(
        title: const Text("Autorisation"),
        backgroundColor: primaryColor,
        elevation: 0,
      ),
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Résumé
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('📅 Date : $date', style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  const Text('🟢 État : Présent', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  const Text('🍽️ Ticket Restaurant : 1', style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Formulaire d’autorisation
            const Text("Type d'absence :", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: selectedMotif,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: ['Motif 1', 'Motif 2', 'Motif 3']
                  .map((motif) => DropdownMenuItem(value: motif, child: Text(motif)))
                  .toList(),
              onChanged: (val) => setState(() => selectedMotif = val!),
            ),
            const SizedBox(height: 12),

            const Text("Heure de début :", style: TextStyle(fontWeight: FontWeight.bold)),
            ElevatedButton(
              onPressed: pickStartTime,
              style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
              child: Text(startTime != null ? startTime!.format(context) : 'Choisir l\'heure'),
            ),
            const SizedBox(height: 12),

            const Text("Heure de fin :", style: TextStyle(fontWeight: FontWeight.bold)),
            ElevatedButton(
              onPressed: pickEndTime,
              style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
              child: Text(endTime != null ? endTime!.format(context) : 'Choisir l\'heure'),
            ),
            const SizedBox(height: 12),

            const Text("Commentaire :", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              controller: commentController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Entrez un commentaire',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            Center(
              child: ElevatedButton.icon(
                onPressed: addAutorisation,
                icon: const Icon(Icons.check),
                label: const Text("Valider"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 30),

            const Text("Rechercher une autorisation :", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              controller: searchController,
              decoration: const InputDecoration(
                hintText: 'Tapez pour filtrer',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() {}),
            ),
            const SizedBox(height: 20),

            const Text("Historique :", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('Motif')),
                  DataColumn(label: Text('Début')),
                  DataColumn(label: Text('Fin')),
                  DataColumn(label: Text('Commentaire')),
                ],
                rows: autorisations
                    .where((aut) => aut['motif']!
                        .toLowerCase()
                        .contains(searchController.text.toLowerCase()))
                    .map((aut) => DataRow(cells: [
                          DataCell(Text(aut['motif']!)),
                          DataCell(Text(aut['debut']!)),
                          DataCell(Text(aut['fin']!)),
                          DataCell(Text(aut['commentaire']!)),
                        ]))
                    .toList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
