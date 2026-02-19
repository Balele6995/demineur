import 'dart:io';
import 'dart:math';

import 'package:ansicolor/ansicolor.dart';
import 'package:demineur/demineur.dart';



void main(List<String> arguments) {
  var execution = true;
  String? choixUtilisateur;
  int largeurGrille = 8;
  int hauteurGrille = 8;
  int tailleGrille = largeurGrille * hauteurGrille;
  int nombreMines = 5;
  final penVert =AnsiPen()..green();

 var grille =genererGrille (largeurGrille ,hauteurGrille,nombreMines);
 var cellulesActivites = List<bool>.generate(tailleGrille,(i) => false);
  while(execution) {
    //TODO nettoyer l'ecran
    stdout.write('\x1B[2J\x1B[0;0H');


    print("♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️");
    print("🔱     DEMINEUR      🔱");
    print("♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️♾️");

    //TODO afficher le dernier coup ou un message d'erreur ou le message de Game Over
    if(choixUtilisateur != null) {
    print("dernier coup: ${penVert(choixUtilisateur)}");
  
    }
    //TODO afficher la grille
    afficherGrilleTest(largeurGrille, hauteurGrille, grille,cellulesActivites);

    //TODO informer l'utilisateur qu'il peut jouer
    stdout.write(penVert("Saisissez votre coup (cl) ou q pour quitter: "));
    choixUtilisateur = stdin.readLineSync();
    choixUtilisateur = choixUtilisateur?.toLowerCase();
    if(choixUtilisateur == null) {
      print("erreur");
      continue;
    }
      execution = choixUtilisateur != "q";
      if(choixUtilisateur.length < 2) {
        stdout.writeln("[erreur]:choix invalide");
        continue;
      }
      var index;
      cellulesActivites[index]= true;

  }
}
