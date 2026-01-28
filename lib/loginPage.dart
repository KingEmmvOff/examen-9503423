import 'package:examen/main.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final controllerLogin = TextEditingController();
  final controllerPassword = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Text(
            "Bienvenue sur la page de connexion de notre application de gestion des étudiants",
          ),
          TextField(
            controller: controllerLogin,
            decoration: InputDecoration(
              label: Text("identifiant"),
              hintText: "Veuillez entrer votre nom",
            ),
          ),
          SizedBox(height: 10),

          TextField(
            controller: controllerPassword,
            decoration: InputDecoration(
              label: Text("mot de passe"),
              hintText: "Veuillez entrer votre mot de passe",
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              if (controllerLogin.text == "admin" &&
                  controllerPassword.text == "password") {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                    builder: (context) => const StudentListPage(),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      ' Les identifiants et / ou le mot de passe sont incorrects',
                    ),
                  ),
                );
              }
            },
            child: Text("Connexion à l'application"),
          ),
          Text(
            "Simple tap ou double tap pour modifier un étudiant / slider de la gauche vers la droite pour supprimer",
          ),
        ],
      ),
    );
  }
}
