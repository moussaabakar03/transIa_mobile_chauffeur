class Billet {
  final String id;
  final String nomPassager;
  final String numeroSiege;
  final String statut; // ex: 'VALIDE', 'EN_ATTENTE', 'EMBARQUE'
  final String? qrCode;

  Billet({
    required this.id,
    required this.nomPassager,
    required this.numeroSiege,
    required this.statut,
    this.qrCode,
  });
}