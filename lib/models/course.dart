class Course {
  int? id;
  String intitule;
  double ponderation;

  Course({
    this.id,
    required this.intitule,
    required this.ponderation,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'intitule': intitule,
      'ponderation': ponderation,
    };
  }

  factory Course.fromMap(Map<String, dynamic> map) {
    return Course(
      id: map['id'],
      intitule: map['intitule'],
      ponderation: map['ponderation'],
    );
  }
}