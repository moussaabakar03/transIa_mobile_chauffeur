import 'package:flutter/material.dart';
import 'package:transia_mobile_chauffeur/features/reservations/presentation/domain/models/billet.dart';

class CartePassager extends StatelessWidget {
  final Billet billet;
  final bool estResponsable;

  const CartePassager({
    Key? key,
    required this.billet,
    this.estResponsable = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        billet.nomPassager,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      if (estResponsable)
                        const Padding(
                          padding: EdgeInsets.only(left: 8),
                          child: Icon(Icons.star, color: Colors.amber, size: 18),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('Siège ${billet.numeroSiege}'),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: billet.statut == 'PAYE' ? Colors.green.shade100 : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    billet.statut == 'PAYE' ? 'Payé' : 'Non payé',
                    style: TextStyle(
                      color: billet.statut == 'PAYE' ? Colors.green.shade700 : Colors.red.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () {
                    // Action à venir (marquer embarqué)
                  },
                  icon: const Icon(Icons.check_circle_outline, size: 18),
                  label: const Text('Embarquer'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}