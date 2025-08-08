import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class RapportPage extends StatefulWidget {
  const RapportPage({super.key});

  @override
  State<RapportPage> createState() => _RapportPageState();
}

class _RapportPageState extends State<RapportPage> {
  DateTime? _startDate;
  DateTime? _endDate;
  final TextEditingController _extraInfoController = TextEditingController();

  Future<void> _pickDate(BuildContext context, bool isStart) async {
    DateTime initialDate = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      helpText: isStart ? 'Choisir la date de début' : 'Choisir la date de fin',
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Colors.blue.shade800;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rapport'),
        backgroundColor: primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date de début
            const Text("Date de début :", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            ElevatedButton.icon(
              icon: const Icon(Icons.calendar_today),
              label: Text(_startDate == null
                  ? "Sélectionner"
                  : DateFormat('dd/MM/yyyy').format(_startDate!)),
              onPressed: () => _pickDate(context, true),
              style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
            ),
            const SizedBox(height: 20),

            // Date de fin
            const Text("Date de fin :", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            ElevatedButton.icon(
              icon: const Icon(Icons.calendar_today),
              label: Text(_endDate == null
                  ? "Sélectionner"
                  : DateFormat('dd/MM/yyyy').format(_endDate!)),
              onPressed: () => _pickDate(context, false),
              style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
            ),
            const SizedBox(height: 30),

            // Zone de texte
            const Text("Importer autre chose dans le rapport :",
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              controller: _extraInfoController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Saisissez ici les informations supplémentaires...",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            const SizedBox(height: 30),

            // Bouton Importer
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.upload_file),
                label: const Text("Importer"),
                onPressed: () {
                  // Future logic here
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("Importation réussie"),
                      content: const Text("Les données ont été importées dans le rapport."),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Fermer"),
                        ),
                      ],
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
