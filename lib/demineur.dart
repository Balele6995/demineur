import 'dart:io';
import 'dart:math';

void afficherGrilleTest(int largeurGrille, int hauteurGrille, List<int> grille, List<bool> cellulesActivites){
  stdout.write("c/l  a   b   c   d   e   f   g   h\n");
  stdout.writeln("    --------------------------------");
  var numcol = 1;
   for(var i = 0; i < grille.length; i++){
    if (i % largeurGrille == 0){
      stdout.write("$numcol   ");
      numcol += 1;
    }

    stdout.write("| ${grille[i]} ");
    if (i % largeurGrille == largeurGrille - 1) {
      stdout.write("|\n    ---------------------------------\n");

    }
   }
}




void afficherGrille(int largeurGrille, int hauteurGrille, List<int> grille){
  stdout.write("c/l  a   b   c   d   e   f   g   h\n");
  stdout.writeln("    --------------------------------");
  var numcol = 1;
   for(var i = 0; i < grille.length; i++){
    if (i % largeurGrille == 0){
      stdout.write("$numcol   ");
      numcol += 1;
    }

    var cellulesActivites;
    stdout.write(cellulesActivites[i] ? "| ${grille[i]}" : "| X ");
    if (i % largeurGrille == largeurGrille - 1) {
      stdout.write("|\n    ---------------------------------\n");

    }
   }
}

List<int> genererGrille(int largeurGrille, int hauteurGrille, int nombreMines){
  final tailleGrille = largeurGrille * hauteurGrille;
  final grille = List<int>.generate(tailleGrille, (i) => 0);
  final random = Random();
  var minesPlacess = 0;
  var index = 0;

  while(minesPlacess < nombreMines){
    // Nous tenons de placer d'une facon aleatoire une mines
    if(grille[index] != -1) {
    grille[index] = random.nextInt(8) -1;
    if (grille[index] == -1){
      minesPlacess++; // si une mine est place , nous incrementons le compteur de mines
    }
  }
  index++;
  if (index == tailleGrille){
    // Nous reinitialisons le compte de la grille pour le cas ou il ya un nombre insiffissant de mines
    index = 0;
     }
    }
    // nous calculons la valeur de chaque cellule non mines
    for(var i=0; i < tailleGrille; i++){
      if (grille[i] ==1) continue;
      var x = i% largeurGrille;
      var y = i ~/ largeurGrille;

      var minescomptes = 0;

      for(var dx = -1; dx <= 1; dx ++){
        for(var dy = -1; dy <= 1; dy++){
          if (dx == 0 && dy == 0) continue;
          var nx = y + dx;
          var ny = y + dy;

          if(ny >= 0 && ny < largeurGrille && nx >= 0 && nx < hauteurGrille) {
            var nouvelIndex = ny * largeurGrille + nx;
            if (grille[nouvelIndex] == -1) minescomptes++;
         }
      }
    }
    grille[i] = minescomptes;
  }
  return grille;
}