import 'package:flutter/material.dart';
import 'package:transia_mobile_chauffeur/widgets/passagers_card.dart';

class Passagers_screen extends StatefulWidget {
  const Passagers_screen({super.key});

  @override
  State<Passagers_screen> createState() => _Passagers_screenState();
}

class _Passagers_screenState extends State<Passagers_screen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      //color: Colors.amber,
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            child: Text("Passagers", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          SizedBox(height: 10),
          Container(
            child: Column(
              children: [
                Container(
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                      hintText: 'Recherche par nom, numéro siège',
                      hintStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(Icons.search)
                    )
                  )
                ),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.all(10),
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(color: Colors.grey, borderRadius: BorderRadius.all(Radius.circular(10))),
                  child: TextButton.icon(onPressed: () {}, icon: Icon(Icons.filter_list, color: Colors.white,), label: Text("Filtrer", style: TextStyle(color: Colors.white))),
                ),
                SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  child: PassagersCard(),
                ),
              ]
            )
          )
        ]
      )
    );
  }
}
