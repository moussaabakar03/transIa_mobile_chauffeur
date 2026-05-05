import 'reservation.dart';
import 'billet.dart';

final List<Reservation> reservationsMock = [
  Reservation(
    id: '1',
    nomResponsable: 'Jean Dupont',
    nombrePlace: 2,
    statut: 'CONFIRMEE',
    billets: [
      Billet(id: 'b1', nomPassager: 'Jean Dupont', numeroSiege: '12A', statut: 'PAYE'),
      Billet(id: 'b2', nomPassager: 'Marie Dupont', numeroSiege: '12B', statut: 'NON_PAYE'),
    ],
  ),
  Reservation(
    id: '2',
    nomResponsable: 'Sophie Bernard',
    nombrePlace: 1,
    statut: 'CONFIRMEE',
    billets: [
      Billet(id: 'b3', nomPassager: 'Sophie Bernard', numeroSiege: '08D', statut: 'PAYE'),
    ],
  ),
  Reservation(
    id: '3',
    nomResponsable: 'Pierre Morel',
    nombrePlace: 1,
    statut: 'CONFIRMEE',
    billets: [
      Billet(id: 'b4', nomPassager: 'Pierre Morel', numeroSiege: '05B', statut: 'PAYE'),
    ],
  ),
];