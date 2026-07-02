class Bulletin {
  int? id;
  int idEtudiant;
  double moyenne;
  String? dateImpression;

  Bulletin({
    this.id,
    required this.idEtudiant,
    required this.moyenne,
    this.dateImpression,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'id_etudiant': idEtudiant,
      'moyenne': moyenne,
      'date_impression': dateImpression,
    };
  }

  factory Bulletin.fromMap(Map<String, dynamic> map) {
    return Bulletin(
      id: map['id'],
      idEtudiant: map['id_etudiant'],
      moyenne: map['moyenne'],
      dateImpression: map['date_impression'],
    );
  }
}
