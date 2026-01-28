import 'info_etudiants.dart';

class StudentRepository {
  final List<Student> _students = [];

  bool add(Student s) {
    if (_students.any((e) => e.numero == s.numero)) return false;
    _students.add(s);
    return true;
  }

  bool update(Student s) {
    final idx = _students.indexWhere((e) => e.numero == s.numero);
    if (idx == -1) return false;
    _students[idx] = s;
    return true;
  }

  bool remove(String numero) {
    final before = _students.length;
    _students.removeWhere((e) => e.numero == numero);
    return _students.length < before;
  }

  List<Student> getAll() => List.unmodifiable(_students);

  Student? findByNumero(String numero) {
    for (final e in _students) {
      if (e.numero == numero) return e;
    }
    return null;
  }

  List<Student> findByNom(String nom) {
    final q = nom.toLowerCase();
    return _students.where((e) => e.nom.toLowerCase().contains(q)).toList();
  }

  List<Student> search(String query) {
    final q = query.toLowerCase();
    return _students
        .where(
          (e) =>
              e.numero.contains(q) ||
              e.nom.toLowerCase().contains(q) ||
              e.prenom.toLowerCase().contains(q),
        )
        .toList();
  }

  double average() {
    if (_students.isEmpty) return 0.0;
    final sum = _students.fold<double>(0.0, (prev, e) => prev + e.note);
    return sum / _students.length;
  }

  double? bestNote() {
    if (_students.isEmpty) return null;
    return _students.map((e) => e.note).reduce((a, b) => a > b ? a : b);
  }

  double? worstNote() {
    if (_students.isEmpty) return null;
    return _students.map((e) => e.note).reduce((a, b) => a < b ? a : b);
  }

  int countAdmis() => _students.where((e) => e.note >= 10.0).length;

  int countAjournes() => _students.where((e) => e.note < 10.0).length;
}
