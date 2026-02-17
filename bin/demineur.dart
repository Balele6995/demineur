import 'dart:io';

void afficherGrille(int largeurGrille, int hauteurGrille, List<int> grille){
  stdout.write("c/l  a   b   c   d   e   f   g   h");
  stdout.write("    -------------------------------");
  var numcol = 1;
   for(var i = 0; i < grille.length; i++){
    if (i % largeurGrille == 0){
      stdout.write("$numcol   ");
      numcol += 1;
    }

    stdout.write("| X ");
    if (i % largeurGrille == largeurGrille -1) {
      stdout.write("|\n    ---------------------------------\n");

    }
   }
}
void main(List<String> arguments) {
  var execution = true;
  String? choixUtilisateur;
  int largeurGrille = 8;
  int hauteurGrille = 8;
  int tailleGrille = largeurGrille * hauteurGrille;

 var grille = List<int>.generate(tailleGrille, (i) => 0);
  while(execution) {
    //TODO nettoyer l'ecran
    print(".=.=.=.=.=.=.=.=.=.=.=.=");
    print("-      DEMINEUR        -");
    print(".=.=.=.=.=.=.=.=.=.=.=.=");
    //TODO afficher le dernier coup ou un message d'erreur ou le message de Game Over
    if(choixUtilisateur != null) {
    print("dernier coup: $choixUtilisateur");
    }
    //TODO afficher la grille
    afficherGrille(largeurGrille, hauteurGrille, grille);
    //TODO informer l'utilisateur qu'il peut jouer
    stdout.write("Saisissez votre coup (cl) ou q pour quitter: ");
    choixUtilisateur = stdin.readLineSync();
    choixUtilisateur = choixUtilisateur?.toLowerCase();
    execution = choixUtilisateur != "q";
    //TODO valider si le choix de l'utilisateur est un coup valide.

  }
}
