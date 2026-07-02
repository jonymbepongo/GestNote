class Student {
  int? id;
  String nom;
  String prenom;
  String promotion;
  String email;
  String telephone;

  Student({
    this.id,
    required this.nom,
    required this.prenom,
    required this.promotion,
    required this.email,
    required this.telephone,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'promotion': promotion,
      'email': email,
      'telephone': telephone,
    };
  }

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['id'],
      nom: map['nom'],
      prenom: map['prenom'],
      promotion: map['promotion'],
      email: map['email'],
      telephone: map['telephone'],
    );
  }
}