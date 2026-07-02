import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import 'core/utils/constantes.dart';
import 'features/auth/chargement_page.dart';
import 'package:get/get.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const GestionEtudiantApp());
}

class GestionEtudiantApp extends StatelessWidget {
  const GestionEtudiantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      title: Constantes.nomApplication,

      theme: ThemeData(
        primarySwatch: Colors.blue,

        scaffoldBackgroundColor: Constantes.couleurFond,

        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 2,
        ),
      ),

      home: const ChargementPage(),
    );
  }
}
