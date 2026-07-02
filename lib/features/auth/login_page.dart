// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';

import '../../controllers/auth_controller.dart';
import '../../core/utils/constantes.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_textfield.dart';
import '../../core/widgets/loading_widget.dart';
import '../../models/user.dart';
import '../home/home_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final AuthController authController = AuthController();

  bool chargement = false;

  Future<void> connexion() async {
    setState(() {
      chargement = true;
    });

    User? utilisateur = await authController.connecter(
      emailController.text.trim(),
      passwordController.text.trim(),
    );

    setState(() {
      chargement = false;
    });

    if (utilisateur != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomePage(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Email ou mot de passe incorrect."),
        ),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (chargement) {
      return const Scaffold(
        body: LoadingWidget(),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Connexion"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(Constantes.marge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.school,
              size: 80,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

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
              texte: "Se connecter",
              icone: Icons.login,
              onPressed: connexion,
            ),

            const SizedBox(height: 10),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RegisterPage(),
                  ),
                );
              },
              child: const Text(
                "Créer un compte",
              ),
            ),
          ],
        ),
      ),
    );
  }
}