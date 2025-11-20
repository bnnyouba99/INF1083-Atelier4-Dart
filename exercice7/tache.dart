void main() {
  var t1 = Tache("Tâche 1");
  var t2 = Tache("Tâche 2");
  var t3 = Tache("Tâche 3");

  print("Nombre total de tâches: ${Tache.nombreTotal}");
}
class Tache {
  String description;
  static int nombreTotal = 0;
 Tache(this.description) {
    nombreTotal++;
  }
}