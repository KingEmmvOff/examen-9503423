import 'package:flutter/material.dart';
import 'info_etudiants.dart';
import 'liste_etudiants.dart';
import 'loginPage.dart';

final studentRepo = StudentRepository();

//Bon comme la page de connexion n'a pas été spécifié dans le sujet, c'est pourquoi j'ai commencé directement par les autres mais j'ai pas eu le temps de le faire.
//Un simple tap ou même un double tap peut ouvrir directement la modification d'un étudinat.
//Pour supprimer un étudiant, vous pouvez slider de gauche vers la droite  avec une fenrêtre flottante de confirmation.

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion étudiants',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const LoginPage(),
    );
  }
}

class StudentListPage extends StatefulWidget {
  const StudentListPage({super.key});

  @override
  State<StudentListPage> createState() => _StudentListPageState();
}

class _StudentListPageState extends State<StudentListPage> {
  final repo = studentRepo;
  String query = '';

  @override
  void initState() {
    super.initState();

    repo.add(
      Student(
        numero: '0001',
        nom: 'Diakité',
        prenom: 'Mamadou',
        classe: '3II',
        note: 12.5,
      ),
    );
    repo.add(
      Student(
        numero: '0002',
        nom: 'Diakité',
        prenom: 'Kadidiatou',
        classe: '3II',
        note: 9.0,
      ),
    );

    repo.add(
      Student(
        numero: '0003',
        nom: 'Doumbia',
        prenom: 'Cheick Bounama',
        classe: '3II',
        note: 13,
      ),
    );

    repo.add(
      Student(
        numero: '0004',
        nom: 'Bagayoko',
        prenom: 'Sekou',
        classe: '3II',
        note: 12,
      ),
    );

    repo.add(
      Student(
        numero: '0005',
        nom: 'Coulibaly',
        prenom: 'Bakary',
        classe: '3II',
        note: 10,
      ),
    );

    repo.add(
      Student(
        numero: '0006',
        nom: 'Komé',
        prenom: 'Astan',
        classe: '3ISR',
        note: 9.0,
      ),
    );

    repo.add(
      Student(
        numero: '0007',
        nom: 'THERA',
        prenom: 'Mahamane',
        classe: '3ISR',
        note: 5,
      ),
    );
  }

  void openForm([Student? s]) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => StudentFormPage(student: s)),
    );
    if (result == true) setState(() {});
  }

  void showStats() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => StatsPage(repo: repo)),
    );
  }

  void confirmDelete(Student s) async {}

  @override
  Widget build(BuildContext context) {
    final list = query.isEmpty ? repo.getAll() : repo.search(query);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des étudiants'),
        actions: [
          IconButton(onPressed: showStats, icon: const Icon(Icons.bar_chart)),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Rechercher par numéro ou nom',
              ),
              onChanged: (v) => setState(() => query = v.trim()),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                final s = list[index];
                return Dismissible(
                  key: ValueKey(s.numero),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  confirmDismiss: (_) async {
                    final ok = await showDialog<bool>(
                      context: context,
                      builder: (c) => AlertDialog(
                        title: const Text('Supprimer'),
                        content: Text('Supprimer ${s.nom} ${s.prenom} ?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(c, false),
                            child: const Text('Annuler'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(c, true),
                            child: const Text('Supprimer'),
                          ),
                        ],
                      ),
                    );
                    if (ok == true) {
                      setState(() => repo.remove(s.numero));
                      return true;
                    }
                    return false;
                  },
                  child: ListTile(
                    title: Text('${s.nom} ${s.prenom}'),
                    subtitle: Text(
                      'N°: ${s.numero}  Classe: ${s.classe}  Note: ${s.note.toStringAsFixed(1)}/20',
                    ),
                    onTap: () => openForm(s),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => openForm(null),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class StudentFormPage extends StatefulWidget {
  final Student? student;
  const StudentFormPage({super.key, this.student});

  @override
  State<StudentFormPage> createState() => _StudentFormPageState();
}

class _StudentFormPageState extends State<StudentFormPage> {
  final _formKey = GlobalKey<FormState>();
  final repo = studentRepo;
  late String numero;
  late String nom;
  late String prenom;
  late String classe;
  late String noteStr;

  @override
  void initState() {
    super.initState();
    final s = widget.student;
    numero = s?.numero ?? '';
    nom = s?.nom ?? '';
    prenom = s?.prenom ?? '';
    classe = s?.classe ?? '';
    noteStr = s != null ? s.note.toString() : '';
  }

  void save() {
    if (!_formKey.currentState!.validate()) return;
    final n = double.parse(noteStr.replaceAll(',', '.'));
    final s = Student(
      numero: numero,
      nom: nom,
      prenom: prenom,
      classe: classe,
      note: n,
    );
    if (widget.student == null) {
      final ok = repo.add(s);
      if (!ok) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(' Ce Numéro est déjà utilisé')),
        );
        return;
      }
    } else {
      repo.update(s);
    }
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.student == null
              ? 'Ajouter un étudiant'
              : 'Modifier un étudiant',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                initialValue: numero,
                decoration: const InputDecoration(
                  labelText: 'Numéro (4 chiffres)',
                ),
                keyboardType: TextInputType.number,
                maxLength: 4,
                onChanged: (v) => numero = v.trim(),
                validator: (v) {
                  if (v == null || v.trim().length != 4)
                    return 'Le numéro d\'étudiant doit faire 4 chiffres ';

                  return null;
                },
              ),
              TextFormField(
                initialValue: nom,
                decoration: const InputDecoration(labelText: 'Nom'),
                onChanged: (v) => nom = v.trim(),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Requis' : null,
              ),
              TextFormField(
                initialValue: prenom,
                decoration: const InputDecoration(labelText: 'Prénom'),
                onChanged: (v) => prenom = v.trim(),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Requis' : null,
              ),
              TextFormField(
                initialValue: classe,
                decoration: const InputDecoration(labelText: 'Classe'),
                onChanged: (v) => classe = v.trim(),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Requis' : null,
              ),
              TextFormField(
                initialValue: noteStr,
                decoration: const InputDecoration(
                  labelText: 'Note finale (0-20)',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (v) => noteStr = v.trim(),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Requis';
                  final parsed = double.tryParse(v.replaceAll(',', '.'));
                  if (parsed == null) return 'Nombre invalide';
                  if (parsed < 0 || parsed > 20)
                    return ' La note Doit être entre 0 et 20';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: save, child: const Text('Enregistrer')),
            ],
          ),
        ),
      ),
    );
  }
}

class StatsPage extends StatelessWidget {
  final StudentRepository repo;
  const StatsPage({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    final avg = repo.average();
    final best = repo.bestNote();
    final worst = repo.worstNote();
    final admis = repo.countAdmis();
    final ajournes = repo.countAjournes();
    return Scaffold(
      appBar: AppBar(title: const Text('Statistiques')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Moyenne: ${avg.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              'Meilleure note: ${best?.toStringAsFixed(1) ?? '-'}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              'Plus faible note: ${worst?.toStringAsFixed(1) ?? '-'}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text('Admis: $admis', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Ajournés: $ajournes', style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
