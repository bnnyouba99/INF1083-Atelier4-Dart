class Livre {
  String titre;
  String auteur;
 final int _pages = 200; // chaque livre a 200 pages
  static int totalLivres = 0;

   Livre(this.titre, this.auteur) {
    totalLivres++;
  }

  int get pages => _pages;

  void afficherInfos() {
    print("Titre: $titre, Auteur: $auteur, Pages: $_pages");
  }

  static void afficherTotalLivres() {
    print("Total de livres créés: $totalLivres");
  }
}

class Roman extends Livre {
  String genre;

  Roman(String titre, String auteur, this.genre) : super(titre, auteur);

  @override
  void afficherInfos() {
    print("Titre: $titre, Auteur: $auteur, Genre: $genre, Pages: $pages");
  }
}
void main() {
  var livre1 = Livre("1984", "George Orwell");
  var livre2 = Livre("Le Petit Prince", "Antoine de Saint-Exupéry");

  livre1.afficherInfos();
  livre2.afficherInfos();
  Livre.afficherTotalLivres();
  var roman1 = Roman("Le Comte de Monte-Cristo", "Alexandre Dumas", "Aventure");
  var roman2 = Roman("Da Vinci Code", "Dan Brown", "Thriller");

  roman1.afficherInfos();
  roman2.afficherInfos();
}