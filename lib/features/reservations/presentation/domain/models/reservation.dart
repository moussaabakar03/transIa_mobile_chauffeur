import 'billet.dart';

class Reservation {
  final String id;
  final String nomResponsable;
  final int nombrePlace;
  final String statut; // 'EN_ATTENTE', 'CONFIRMEE', etc.
  final List<Billet> billets;

  Reservation({
    required this.id,
    required this.nomResponsable,
    required this.nombrePlace,
    required this.statut,
    required this.billets,
  });
}