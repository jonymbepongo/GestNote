import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../controllers/course_controller.dart';
import '../../controllers/student_controller.dart';
import '../../core/utils/constantes.dart';
import '../auth/login_page.dart';
import '../course/course_page.dart';
import '../student/student_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AuthController _authController = AuthController();
  final StudentController _studentController = StudentController();
  final CourseController _courseController = CourseController();

  late Future<_DashboardData> _dashboardFuture;

  @override
  void initState() {
    super.initState();
    _dashboardFuture = _chargerDashboard();
  }

  Future<_DashboardData> _chargerDashboard() async {
    final resultats = await Future.wait([
      _studentController.nombreEtudiants(),
      _courseController.nombreCours(),
    ]);

    return _DashboardData(
      nombreEtudiants: resultats[0],
      nombreCours: resultats[1],
    );
  }

  Future<void> _actualiserDashboard() async {
    final future = _chargerDashboard();

    setState(() {
      _dashboardFuture = future;
    });

    await future;
  }

  Future<void> _ouvrirEtudiants() async {
    await Get.to(() => const EtudiantPage());
    _actualiserDashboard();
  }

  Future<void> _ouvrirCours() async {
    await Get.to(() => const CoursPage());
    _actualiserDashboard();
  }

  void _confirmerDeconnexion() {
    Get.defaultDialog(
      title: "Deconnexion",
      middleText: "Voulez-vous vraiment vous deconnecter ?",
      textConfirm: "Oui",
      textCancel: "Non",
      confirmTextColor: Colors.white,
      onConfirm: () async {
        await _authController.deconnexion();
        Get.offAll(() => const LoginPage());
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Accueil"),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: "Deconnexion",
            onPressed: _confirmerDeconnexion,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _actualiserDashboard,
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            _FacHeader(
              dashboardFuture: _dashboardFuture,
            ),
            const SizedBox(height: 28),
            _MenuCard(
              title: "Gestion etudiant",
              subtitle: "Afficher, ajouter et modifier les etudiants",
              icon: Icons.school_rounded,
              color: Colors.blue,
              onTap: _ouvrirEtudiants,
            ),
            const SizedBox(height: 16),
            _MenuCard(
              title: "Gestion des cours",
              subtitle: "Afficher, ajouter et modifier les cours",
              icon: Icons.menu_book_rounded,
              color: Colors.teal,
              onTap: _ouvrirCours,
            ),
          ],
        ),
      ),
    );
  }
}

class _FacHeader extends StatelessWidget {
  final Future<_DashboardData> dashboardFuture;

  const _FacHeader({
    required this.dashboardFuture,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Constantes.couleurPrincipale,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "HEC-KIN",
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "Tableau de bord",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 22),
          FutureBuilder<_DashboardData>(
            future: dashboardFuture,
            builder: (context, snapshot) {
              final data = snapshot.data;

              return Row(
                children: [
                  Expanded(
                    child: _DashboardBox(
                      title: "Etudiants",
                      value: data?.nombreEtudiants.toString() ?? "...",
                      icon: Icons.groups_rounded,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _DashboardBox(
                      title: "Cours",
                      value: data?.nombreCours.toString() ?? "...",
                      icon: Icons.library_books_rounded,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DashboardBox extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _DashboardBox({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 26,
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _MenuCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(25),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 34,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: Colors.grey.shade500,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardData {
  final int nombreEtudiants;
  final int nombreCours;

  const _DashboardData({
    required this.nombreEtudiants,
    required this.nombreCours,
  });
}
