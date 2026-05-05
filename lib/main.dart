import 'package:flutter/material.dart';
import 'features/reservations/presentation/pages/liste_reservations_page.dart';

void main() {
  runApp(const TransiaChauffeurApp());
}

class TransiaChauffeurApp extends StatelessWidget {
  const TransiaChauffeurApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Transia Chauffeur',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ListeReservationsPage(),
    );
  }
}






/*import 'package:flutter/material.dart';
import 'package:transia_mobile_chauffeur/screens/passagers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TransIa',
      // theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Transia",
            style: TextStyle(
              color: Colors.blueAccent,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.white,
          actions: [
            CircleAvatar(
              backgroundImage: NetworkImage("https://i.pinimg.com/736x/74/79/f0/7479f03e26e1991ea6b6aacad039c8bf.jpg"),
            ),
            /*IconButton(onPressed: () {}, icon: Icon(Icons.search)),
            IconButton(onPressed: () {}, icon: Icon(Icons.person_3)),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.keyboard_double_arrow_down_sharp),
            ),*/
          ],

          //elevation: 10,
        ),

        body: Passagers_screen(),


        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white,
          selectedItemColor: Colors.blueAccent,
          unselectedItemColor: Colors.grey,
          elevation: 10,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Dashbord"),
            BottomNavigationBarItem(icon: Icon(Icons.document_scanner), label: "Scan"),
            BottomNavigationBarItem(icon: Icon(Icons.people_outline_sharp), label: "Passagers"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil")
          ],
      ),
    ),
    );
  }
}*/
