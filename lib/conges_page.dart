import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CongesPage extends StatefulWidget {
  const CongesPage({super.key});

  @override
  State<CongesPage> createState() => _CongesPageState();
}

class _CongesPageState extends State<CongesPage> {
  String selectedMotif = 'Motif 1';
  DateTime? startDate;
  DateTime? endDate;
  String startPeriod = 'Matin';
  String endPeriod = 'Matin';

  final joursCtrl = TextEditingController();
  final soldeCtrl = TextEditingController();
  final nouveauSoldeCtrl = TextEditingController();
  final maxCtrl = TextEditingController();
  final causeCtrl = TextEditingController();
  final searchCtrl = TextEditingController();

  final List<Map<String, String>> congesList = [];

  void _pickDate(bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
        } else {
          endDate = picked;
        }
      });
    }
  }

  void _valider() {
    if (startDate != null && endDate != null && causeCtrl.text.isNotEmpty) {
      setState(() {
        congesList.add({
          "motif": selectedMotif,
          "dateDebut": "${DateFormat('yyyy-MM-dd').format(startDate!)} $startPeriod",
          "dateFin": "${DateFormat('yyyy-MM-dd').format(endDate!)} $endPeriod",
          "jours": joursCtrl.text,
          "solde": soldeCtrl.text,
          "nouveauSolde": nouveauSoldeCtrl.text,
          "max": maxCtrl.text,
          "cause": causeCtrl.text,
        });
        // Clear les champs
        joursCtrl.clear();
        soldeCtrl.clear();
        nouveauSoldeCtrl.clear();
        maxCtrl.clear();
        causeCtrl.clear();
        startDate = null;
        endDate = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color primary = Color(0xFF1565C0);
    String date = DateFormat('yyyy-MM-dd').format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Demande de Congés"),
        backgroundColor: primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bloc info date, état, ticket restaurant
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

            DropdownButtonFormField<String>(
              value: selectedMotif,
              decoration: const InputDecoration(
                labelText: "Motif",
                border: OutlineInputBorder(),
              ),
              items: ['Motif 1', 'Motif 2', 'Motif 3']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => selectedMotif = val!),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: primary),
                    onPressed: () => _pickDate(true),
                    child: Text(startDate == null
                        ? "Date début"
                        : DateFormat('yyyy-MM-dd').format(startDate!)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButton<String>(
                    value: startPeriod,
                    isExpanded: true,
                    items: ['Matin', 'Après-midi']
                        .map((val) => DropdownMenuItem(value: val, child: Text(val)))
                        .toList(),
                    onChanged: (val) => setState(() => startPeriod = val!),
                  ),
                )
              ],
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: primary),
                    onPressed: () => _pickDate(false),
                    child: Text(endDate == null
                        ? "Date fin"
                        : DateFormat('yyyy-MM-dd').format(endDate!)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButton<String>(
                    value: endPeriod,
                    isExpanded: true,
                    items: ['Matin', 'Après-midi']
                        .map((val) => DropdownMenuItem(value: val, child: Text(val)))
                        .toList(),
                    onChanged: (val) => setState(() => endPeriod = val!),
                  ),
                )
              ],
            ),
            const SizedBox(height: 12),

            TextField(
              controller: joursCtrl,
              decoration: const InputDecoration(
                  labelText: "Nombre de jours demandés", border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: soldeCtrl,
              decoration: const InputDecoration(labelText: "Solde", border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: nouveauSoldeCtrl,
              decoration: const InputDecoration(labelText: "Nouveau solde", border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: maxCtrl,
              decoration: const InputDecoration(labelText: "Maximum", border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: causeCtrl,
              maxLines: 4,
              decoration: const InputDecoration(labelText: "Cause", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: primary),
              onPressed: _valider,
              child: const Text("Valider"),
            ),
            const SizedBox(height: 24),

            const Divider(),
            const SizedBox(height: 12),
            const Text("Rechercher dans la liste :"),
            TextField(
              controller: searchCtrl,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),

            // Affichage du tableau
            Column(
              children: congesList
                  .where((item) =>
                      item["motif"]!.toLowerCase().contains(searchCtrl.text.toLowerCase()))
                  .map(
                    (data) => Card(
                      child: ListTile(
                        title: Text("${data["dateDebut"]} → ${data["dateFin"]}"),
                        subtitle: Text("Motif: ${data["motif"]}\nCause: ${data["cause"]}"),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
