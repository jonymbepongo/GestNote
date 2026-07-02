import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String texte;
  final VoidCallback? onPressed;
  final Color couleur;
  final Color couleurTexte;
  final double largeur;
  final double hauteur;
  final IconData? icone;

  const CustomButton({
    super.key,
    required this.texte,
    required this.onPressed,
    this.couleur = Colors.blue,
    this.couleurTexte = Colors.white,
    this.largeur = double.infinity,
    this.hauteur = 50,
    this.icone,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: largeur,
      height: hauteur,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: icone != null
            ? Icon(
                icone,
                color: couleurTexte,
              )
            : const SizedBox.shrink(),
        label: Text(
          texte,
          style: TextStyle(
            color: couleurTexte,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: couleur,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}