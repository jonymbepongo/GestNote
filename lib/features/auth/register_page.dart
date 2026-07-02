import 'package:flutter/material.dart';

import '../../controllers/auth_controller.dart';
import '../../core/utils/constantes.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_textfield.dart';
import '../../core/widgets/loading_widget.dart';
import '../../models/user.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nomController = TextEditingController();
  final prenomController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final AuthController authController = AuthController();

  bool chargement = false;

  Future<void> inscrire() async {
    setState(() {
      chargement = true;
    });

    User utilisateur = User(
      nom: nomController.text.trim(),
      prenom: prenomController.text.trim(),
      email: emailController.text.trim(),
      motDePasse: passwordController.text.trim(),
    );

    bool succes = await authController.inscrire(utilisateur);

    setState(() {
      chargement = false;
    });

    if (succes) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Compte créé avec succès."),
        ),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Cet email existe déjà."),
        ),
      );
    }
  }

  @override
  void dispose() {
    nomController.dispose();
    prenomController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (chargement) {
      return const Scaffold(
        body: LoadingWidget(
          message: "Création du compte...",
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Inscription"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(Constantes.marge),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Icon(
              Icons.person_add,
              size: 80,
              color: Colors.blue,
            ),

            const SizedBox(height: 30),

            CustomTextField(
              controller: nomController,
              label: "Nom",
              icon: Icons.person,
            ),

            CustomTextField(
              controller: prenomController,
              label: "Prénom",
              icon: Icons.badge,
            ),

            CustomTextField(
              controller: emailController,
              label: "Email",
              icon: Icons.email,
              keyboardType: TextInputType.emailAddress,
            ),

            CustomTextField(
              controller: passwordController,
              label: "Mot de passe",
              icon: Icons.lock,
              obscureText: true,
            ),

            const SizedBox(height: 20),

            CustomButton(
              texte: "S'inscrire",
              icone: Icons.save,
              onPressed: inscrire,
            ),
          ],
        ),
      ),
    );
  }
}