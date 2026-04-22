// ============================================================
// MODELE DE DONNEES : Note
// ------------------------------------------------------------
// Cette classe represente une note dans l'application.
// Chaque note a : un id, un titre, un contenu, une couleur,
// une date de creation et (optionnellement) une date de modif.
// ============================================================

class Note {
  String id;
  String titre;
  String contenu;
  String couleur; // code couleur hex, ex: "#FFE082"
  DateTime dateCreation;
  DateTime? dateModification; // optionnel (peut etre null)

  Note({
    required this.id,
    required this.titre,
    required this.contenu,
    required this.couleur,
    required this.dateCreation,
    this.dateModification,
  });
}
