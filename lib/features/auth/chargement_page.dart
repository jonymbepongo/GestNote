import 'package:flutter/material.dart';

import '../../bottom_nav_page.dart';
import '../../controllers/auth_controller.dart';
import 'login_page.dart';

class ChargementPage extends StatefulWidget {
  const ChargementPage({super.key});

  @override
  State<ChargementPage> createState() => _ChargementPageState();
}

class _ChargementPageState extends State<ChargementPage> {
  final AuthController _authController = AuthController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _verifierConnexion();
    });
  }

  Future<void> _verifierConnexion() async {
    final utilisateur = await _authController.authState();

    if (!mounted) {
      return;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => utilisateur != null ? const BottomNavPage() : const LoginPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 58,
              backgroundColor: Colors.blue.withValues(alpha: 0.5),
              child: const Icon(
                Icons.school_rounded,
                size: 60,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'gestion des notes',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.blue,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
