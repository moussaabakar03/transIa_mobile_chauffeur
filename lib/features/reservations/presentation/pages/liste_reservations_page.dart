import 'package:flutter/material.dart';
import 'package:transia_mobile_chauffeur/features/reservations/presentation/domain/models/billet.dart';
import 'package:transia_mobile_chauffeur/features/reservations/presentation/domain/models/mock_reservations.dart';
import 'package:transia_mobile_chauffeur/features/reservations/presentation/domain/models/reservation.dart';
import '../widgets/carte_passager.dart';
import '../widgets/barre_recherche.dart';

class ListeReservationsPage extends StatefulWidget {
  const ListeReservationsPage({Key? key}) : super(key: key);

  @override
  State<ListeReservationsPage> createState() => _ListeReservationsPageState();
}

class _ListeReservationsPageState extends State<ListeReservationsPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Reservation> _reservations = [];
  List<Billet> _tousLesBillets = [];
  List<Billet> _billetsAffiches = [];

  @override
  void initState() {
    super.initState();
    _reservations = reservationsMock;
    _extraireTousLesBillets();
    _billetsAffiches = _tousLesBillets;
    _searchController.addListener(_filtrer);
  }

  void _extraireTousLesBillets() {
    _tousLesBillets = [];
    for (var res in _reservations) {
      _tousLesBillets.addAll(res.billets);
    }
  }

  void _filtrer() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _billetsAffiches = _tousLesBillets;
      } else {
        _billetsAffiches = _tousLesBillets.where((billet) {
          return billet.nomPassager.toLowerCase().contains(query) ||
              billet.numeroSiege.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            backgroundImage: NetworkImage("https://i.pinimg.com/474x/58/07/32/58073249ed7563105d0c18ed4768e26d.jpg"),
          ),
        ],

      ),
      body: Column(
        children: [
          Container(

            child: Text("Passagers", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: BarreRecherche(
              controller: _searchController,
              onChanged: (value) {},
            ),
          ),
          Expanded(
            child: _billetsAffiches.isEmpty
                ? const Center(child: Text('Aucun passager trouvé.'))
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _billetsAffiches.length,
              itemBuilder: (context, index) {
                final billet = _billetsAffiches[index];
                final reservation = _reservations.firstWhere(
                      (r) => r.billets.contains(billet),
                  orElse: () => Reservation(
                    id: '', nomResponsable: '', nombrePlace: 0, statut: '', billets: [],
                  ),
                );
                final estResponsable = reservation.billets.isNotEmpty &&
                    reservation.billets.first.id == billet.id;
                return CartePassager(
                  billet: billet,
                  estResponsable: estResponsable,
                );
              },
            ),
          ),
        ],
      ),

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

    );
  }
}