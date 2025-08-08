import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'login_page.dart';
import 'compte_page.dart';
import 'supervision_page.dart';
import 'pointage_page.dart';
import 'autorisation_page.dart';
import 'conges_page.dart';
import 'parametres_page.dart';
import 'rapport_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _navigate(BuildContext context, Widget page) {
    Navigator.of(context).pop(); // Close drawer
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
    });
  }

  void _logout(BuildContext context) {
    Navigator.of(context).pop();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const LoginPage()));
    });
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Colors.blue.shade800;
    final secondaryColor = Colors.blue.shade200;
    final backgroundColor = Colors.white;

    final List<Map<String, String>> tableauPause = [
      {
        "Nom pause": "Pause 1",
        "Nombre de fois": "0",
        "Pause restantes": "0",
        "Quota minutes": "0",
        "Compteur pauses": "0"
      },
      {
        "Nom pause": "Pause 2",
        "Nombre de fois": "0",
        "Pause restantes": "0",
        "Quota minutes": "0",
        "Compteur pauses": "0"
      },
    ];

    final List<Map<String, String>> tableau14Jours = [
      {
        "Jour": "Lundi",
        "Date": "2025-04-21",
        "Pointage": "Pas de planning",
        "Début": "",
        "Fin": ""
      },
      {
        "Jour": "Mardi",
        "Date": "2025-04-22",
        "Pointage": "Pas de planning",
        "Début": "",
        "Fin": ""
      },
      {
        "Jour": "Mercredi",
        "Date": "2025-04-23",
        "Pointage": "Pas de planning",
        "Début": "",
        "Fin": ""
      },
      {
        "Jour": "Jeudi",
        "Date": "2025-04-24",
        "Pointage": "Pas de planning",
        "Début": "",
        "Fin": ""
      },
      {
        "Jour": "Vendredi",
        "Date": "2025-04-25",
        "Pointage": "Pas de planning",
        "Début": "",
        "Fin": ""
      },
      {
        "Jour": "Samedi",
        "Date": "2025-04-26",
        "Pointage": "Pas de planning",
        "Début": "",
        "Fin": ""
      },
      {
        "Jour": "Dimanche",
        "Date": "2025-04-27",
        "Pointage": "Pas de planning",
        "Début": "",
        "Fin": ""
      },
    ];

    String date = DateFormat('dd MMMM yyyy').format(DateTime.now());
    String matricule = "123456";
    String etat = "Présent";
    int ticketRestaurant = 1;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Accueil'),
        backgroundColor: primaryColor,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(color: primaryColor),
              child: const Text('IPSoft',
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            ),
            ListTile(
                leading: const Icon(Icons.person),
                title: const Text('Compte'),
                onTap: () => _navigate(context, const ComptePage())),
            ListTile(
                leading: const Icon(Icons.supervisor_account),
                title: const Text('Supervision'),
                onTap: () => _navigate(context, const SupervisionPage())),
            ListTile(
                leading: const Icon(Icons.qr_code),
                title: const Text('Pointage'),
                onTap: () => _navigate(context, const PointagePage())),
            ListTile(
                leading: const Icon(Icons.vpn_key),
                title: const Text('Autorisation'),
                onTap: () => _navigate(context, const AutorisationPage())),
            ListTile(
                leading: const Icon(Icons.directions_walk),
                title: const Text('Congés'),
                onTap: () => _navigate(context, const CongesPage())),
            ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Paramètres'),
                onTap: () => _navigate(context, const ParametresPage())),
            ListTile(
                leading: const Icon(Icons.book),
                title: const Text('Rapport'),
                onTap: () => _navigate(context, const RapportPage())),
            ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Déconnexion'),
                onTap: () => _logout(context)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Remplacement du Card par ce Container :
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
                  Text('Matricule : $matricule', style: TextStyle(fontSize: 16, color: primaryColor)),
                  const SizedBox(height: 8),
                  Text('🟢 État : $etat', style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('🍽️ Ticket Restaurant : $ticketRestaurant', style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Tableau Pause
            Text('Tableau Pause',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: primaryColor)),
            const SizedBox(height: 12),
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                border: TableBorder.symmetric(inside: BorderSide(color: Colors.grey.shade300)),
                columnWidths: const {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(),
                  2: FlexColumnWidth(),
                  3: FlexColumnWidth(),
                  4: FlexColumnWidth(),
                },
                children: [
                  TableRow(
                    decoration: BoxDecoration(color: primaryColor.withOpacity(0.15)),
                    children: [
                      _tableCell('Nom pause', true),
                      _tableCell('Nombre de fois', true),
                      _tableCell('Pause restantes', true),
                      _tableCell('Quota minutes', true),
                      _tableCell('Compteur pauses', true),
                    ],
                  ),
                  for (var ligne in tableauPause)
                    TableRow(children: [
                      _tableCell(ligne["Nom pause"]!),
                      _tableCell(ligne["Nombre de fois"]!),
                      _tableCell(ligne["Pause restantes"]!),
                      _tableCell(ligne["Quota minutes"]!),
                      _tableCell(ligne["Compteur pauses"]!),
                    ]),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Tableau 14 jours
            Text('Tableau relatif à votre situation au cours des 14 jours :',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: primaryColor)),
            const SizedBox(height: 12),
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                border: TableBorder.symmetric(inside: BorderSide(color: Colors.grey.shade300)),
                columnWidths: const {
                  0: FlexColumnWidth(1.5),
                  1: FlexColumnWidth(2),
                  2: FlexColumnWidth(2),
                  3: FlexColumnWidth(1.5),
                  4: FlexColumnWidth(1.5),
                },
                children: [
                  TableRow(
                    decoration: BoxDecoration(color: primaryColor.withOpacity(0.15)),
                    children: [
                      _tableCell('Jour', true),
                      _tableCell('Date', true),
                      _tableCell('Pointage', true),
                      _tableCell('Début', true),
                      _tableCell('Fin', true),
                    ],
                  ),
                  for (var ligne in tableau14Jours)
                    TableRow(children: [
                      _tableCell(ligne["Jour"]!),
                      _tableCell(ligne["Date"]!),
                      _tableCell(ligne["Pointage"]!),
                      _tableCell(ligne["Début"]!),
                      _tableCell(ligne["Fin"]!),
                    ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tableCell(String text, [bool isHeader = false]) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
          fontSize: isHeader ? 16 : 14,
          color: isHeader ? Colors.black : Colors.grey[800],
        ),
      ),
    );
  }
}
