import 'package:flutter/material.dart';

class ModifierUserPage extends StatefulWidget {
  const ModifierUserPage({super.key});

  @override
  State<ModifierUserPage> createState() => _ModifierUserPageState();
}

class _ModifierUserPageState extends State<ModifierUserPage> {
  List<Map<String, String>> users = [
    {'nom': 'Ali', 'date': '2000-01-01', 'mail': 'ali@mail.com', 'matricule': '1234'},
    {'nom': 'Sara', 'date': '1998-05-10', 'mail': 'sara@mail.com', 'matricule': '5678'},
  ];

  int? selectedIndex;
  final TextEditingController nomController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController mailController = TextEditingController();
  final TextEditingController matriculeController = TextEditingController();

  void selectUser(int index) {
    setState(() {
      selectedIndex = index;
      nomController.text = users[index]['nom']!;
      dateController.text = users[index]['date']!;
      mailController.text = users[index]['mail']!;
      matriculeController.text = users[index]['matricule']!;
    });
  }

  void modifierUser() {
    if (selectedIndex != null) {
      setState(() {
        users[selectedIndex!] = {
          'nom': nomController.text,
          'date': dateController.text,
          'mail': mailController.text,
          'matricule': matriculeController.text,
        };
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Utilisateur modifié avec succès')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modifier un utilisateur')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text("Liste des utilisateurs :", style: TextStyle(fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  return ListTile(
                    title: Text(user['nom']!),
                    subtitle: Text('Matricule: ${user['matricule']}'),
                    trailing: ElevatedButton(
                      onPressed: () => selectUser(index),
                      child: const Text('Modifier'),
                    ),
                  );
                },
              ),
            ),
            if (selectedIndex != null) ...[
              const Divider(),
              const Text("Modifier les informations :", style: TextStyle(fontWeight: FontWeight.bold)),
              TextField(controller: nomController, decoration: const InputDecoration(labelText: 'Nom')),
              TextField(controller: dateController, decoration: const InputDecoration(labelText: 'Date de naissance')),
              TextField(controller: mailController, decoration: const InputDecoration(labelText: 'Mail')),
              TextField(controller: matriculeController, decoration: const InputDecoration(labelText: 'Matricule')),
              const SizedBox(height: 10),
              ElevatedButton(onPressed: modifierUser, child: const Text('Modifier')),
            ]
          ],
        ),
      ),
    );
  }
}
