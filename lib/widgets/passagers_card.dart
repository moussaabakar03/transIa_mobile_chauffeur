import 'package:flutter/material.dart';

class PassagersCard extends StatelessWidget {
  const PassagersCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            child: Row(
              children: [
                Container(
                  child: CircleAvatar(backgroundImage: NetworkImage("https://i.pinimg.com/736x/74/79/f0/7479f03e26e1991ea6b6aacad039c8bf.jpg"),)
                ),
                SizedBox(width: 10),
                Container(
                  child: ListTile(
                    title: Text("ALI MOUSSA"),
                    subtitle: Text("Siège 12. payer"),
                  )
                )
              ]
            ),
          ),
          SizedBox(height: 10),
          Container(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Present", style: TextStyle(color: Colors.green),),
                TextButton(onPressed: () {}, child: Text("Marquer Present", style: TextStyle(color: Colors.blue)), style: TextButton.styleFrom(backgroundColor: Colors.grey)),
              ],
            )
          )
        ]
      ),
    );
  }
}
