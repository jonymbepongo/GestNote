class Note {
  int? id;
  int idEtudiant;
  int idCours;
  double note;
  int totalNote;
double moyenne;

  Note({
    this.id,
    required this.idEtudiant,
    required this.idCours,
    required this.note,
    required this.totalNote,
    required this.moyenne,
    
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'id_etudiant': idEtudiant,
      'id_cours': idCours,
      'note': note,
      'total_note': totalNote,
      'moyenne': moyenne,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      idEtudiant: map['id_etudiant'],
      idCours: map['id_cours'],
      note: map['note'],
      totalNote: map['total_note'],
      moyenne: map['moyenne']
    );
  }
}