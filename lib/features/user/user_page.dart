import 'package:flutter/material.dart';

import '../../controllers/auth_controller.dart';
import '../../models/user.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  final AuthController _authController = AuthController();

  late Future<User?> _utilisateurFuture;

  @override
  void initState() {
    super.initState();
    _utilisateurFuture = _authController.authState();
  }

  String _initiale(User utilisateur) {
    final nom = utilisateur.nom.trim();

    if (nom.isEmpty) {
      return "?";
    }

    return nom[0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mon profil"),
      ),
      body: FutureBuilder<User?>(
        future: _utilisateurFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final utilisateur = snapshot.data;

          if (utilisateur == null) {
            return const Center(
              child: Text("Aucun utilisateur connecte"),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 18),
              Center(
                child: CircleAvatar(
                  radius: 58,
                  backgroundColor: Colors.blue.withValues(alpha: 0.15),
                  child: Text(
                    _initiale(utilisateur),
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 46,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  "${utilisateur.nom} ${utilisateur.prenom}",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 28),
              _InfoTile(
                icon: Icons.badge_rounded,
                label: "Nom",
                value: utilisateur.nom,
              ),
              _InfoTile(
                icon: Icons.person_rounded,
                label: "Prenom",
                value: utilisateur.prenom,
              ),
              _InfoTile(
                icon: Icons.email_rounded,
                label: "Email",
                value: utilisateur.email,
              ),
              _InfoTile(
                icon: Icons.lock_rounded,
                label: "Mot de passe",
                value: utilisateur.motDePasse,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.blue.withValues(alpha: 0.12),
            child: Icon(
              icon,
              color: Colors.blue,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
