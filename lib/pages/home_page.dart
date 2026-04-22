// ============================================================
// PAGE ACCUEIL (HomePage)
// ------------------------------------------------------------
// Affiche la liste de toutes les notes.
// Utilise setState pour mettre a jour la liste.
// ============================================================
import 'package:flutter/material.dart';
import '../models/note.dart';
import 'create_page.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Liste des notes (etat local)
  List<Note> _notes = [];

  // Convertir une couleur hex "#FFE082" en Color Flutter
  Color _hexToColor(String hex) {
    hex = hex.replaceAll('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  // Formater une date en "18/04/2026"
  String _formaterDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  // Aller vers la page CreateNotePage pour creer une nouvelle note
  Future<void> _creerNote() async {
    final nouvelleNote = await Navigator.push<Note>(
      context,
      MaterialPageRoute(builder: (_) => const CreateNotePage()),
    );
    // Si l'utilisateur a valide, on ajoute la note
    if (nouvelleNote != null) {
      setState(() {
        _notes.add(nouvelleNote);
      });
    }
  }

  // Aller vers le detail d'une note
  Future<void> _voirDetail(int index) async {
    final resultat = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(note: _notes[index]),
      ),
    );

    // On gere le retour : note modifiee, supprimee, ou rien
    if (resultat is Note) {
      setState(() {
        _notes[index] = resultat; // Note modifiee
      });
    } else if (resultat == 'deleted') {
      setState(() {
        _notes.removeAt(index); // Note supprimee
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Notes'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      // Si la liste est vide, on affiche un message
      body: _notes.isEmpty
          ? const Center(
              child: Text(
                'Aucune note',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          // Sinon on affiche la liste avec ListView.builder
          : ListView.builder(
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                final note = _notes[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: Container(
                    decoration: BoxDecoration(
                      // Bord gauche colore avec la couleur de la note
                      border: Border(
                        left: BorderSide(
                          color: _hexToColor(note.couleur),
                          width: 6,
                        ),
                      ),
                    ),
                    child: ListTile(
                      title: Text(
                        note.titre,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            // 30 premiers caracteres du contenu
                            note.contenu.length > 30
                                ? '${note.contenu.substring(0, 30)}...'
                                : note.contenu,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _formaterDate(note.dateCreation),
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                      onTap: () => _voirDetail(index),
                    ),
                  ),
                );
              },
            ),

      // Bouton + pour creer une note
      floatingActionButton: FloatingActionButton(
        onPressed: _creerNote,
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add),
      ),
    );
  }
}
