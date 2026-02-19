import 'package:demineur/demineur.dart';
import 'package:test/test.dart';

void main() {
  test('calculate', () {
    expect(calculate(), 42);
  });
}


List<int> genererGrille(tailleGrille, nombreMines, nombreMines){
  var grille = genererGrille(tailleGrille, nombreMines, nombreMines)
  var cellule
  final grille = List<int>.generate(tailleGrille,(i) => 0);
  final random = Random();
  var minesPlacess = 0;
  var index = 0;

  while(minesPlacess < nombreMines){
    if(grille[index] != -1) {
    grille[index] = random.nextInt(8) -1;
    if (grille[index] == -1){
      minesPlacess++;
    }
  }
  index++;
  if (index == tailleGrille){
    index = 0;
    // nous reinitialisons le compteur 
     }
    }
    return grille;
  }