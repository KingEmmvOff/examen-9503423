class Student {
  String numero;
  String nom;
  String prenom;
  String classe;
  double note;

  Student({
    required this.numero,
    required this.nom,
    required this.prenom,
    required this.classe,
    required this.note,
  });

  Student copyWith({
    String? numero,
    String? nom,
    String? prenom,
    String? classe,
    double? note,
  }) {
    return Student(
      numero: numero ?? this.numero,
      nom: nom ?? this.nom,
      prenom: prenom ?? this.prenom,
      classe: classe ?? this.classe,
      note: note ?? this.note,
    );
  }
}
