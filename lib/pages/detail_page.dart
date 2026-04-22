// ============================================================
// PAGE DETAIL (DetailPage)
// ------------------------------------------------------------
// Affiche le detail complet d'une note, avec les options
// Modifier et Supprimer.
// ============================================================
import 'package:flutter/material.dart';
import '../models/note.dart';
import 'create_page.dart';

class DetailPage extends StatelessWidget {
  final Note note;

  const DetailPage({super.key, required this.note});

  // Convertir hex en Color
  Color _hexToColor(String hex) {
    hex = hex.replaceAll('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  // Formater la date : "18 avril 2026 a 14:30"
  String _formaterDate(DateTime date) {
    const mois = [
      'janvier', 'fevrier', 'mars', 'avril', 'mai', 'juin',
      'juillet', 'aout', 'septembre', 'octobre', 'novembre', 'decembre'
    ];
    return '${date.day} ${mois[date.month - 1]} ${date.year} '
        'a ${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';
  }

  // Aller vers la page de modification
  Future<void> _modifier(BuildContext context) async {
    final noteModifiee = await Navigator.push<Note>(
      context,
      MaterialPageRoute(
        builder: (_) => CreateNotePage(noteExistante: note),
      ),
    );
    // Si la note a ete modifiee, on la retourne a HomePage
    if (noteModifiee != null && context.mounted) {
      Navigator.pop(context, noteModifiee);
    }
  }

  // Afficher la boite de confirmation de suppression
  Future<void> _supprimer(BuildContext context) async {
    final confirme = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Supprimer la note ?'),
        content: const Text('Cette action est definitive.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Supprimer',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    // Si l'utilisateur confirme, on retourne 'deleted'
    if (confirme == true && context.mounted) {
      Navigator.pop(context, 'deleted');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Note'),
        backgroundColor: _hexToColor(note.couleur),
        foregroundColor: Colors.black,
        actions: [
          // Bouton Modifier
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _modifier(context),
          ),
          // Bouton Supprimer
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _supprimer(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TITRE
            Text(
              note.titre,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // DATE DE CREATION
            Text(
              'Creee le ${_formaterDate(note.dateCreation)}',
              style: const TextStyle(color: Colors.grey),
            ),
            // Si la note a ete modifiee, on affiche la date de modif
            if (note.dateModification != null)
              Text(
                'Modifiee le ${_formaterDate(note.dateModification!)}',
                style: const TextStyle(color: Colors.grey),
              ),
            const Divider(height: 30),

            // CONTENU (scrollable)
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  note.contenu,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
