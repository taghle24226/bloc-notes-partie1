// ============================================================
// PAGE CREATION / MODIFICATION (CreateNotePage)
// ------------------------------------------------------------
// Formulaire pour creer une nouvelle note ou modifier une
// note existante. Si une note est passee en parametre, on
// pre-remplit les champs (mode modification).
// ============================================================
import 'package:flutter/material.dart';
import '../models/note.dart';

class CreateNotePage extends StatefulWidget {
  // Note optionnelle : si on la passe, on est en mode MODIFIER
  final Note? noteExistante;

  const CreateNotePage({super.key, this.noteExistante});

  @override
  State<CreateNotePage> createState() => _CreateNotePageState();
}

class _CreateNotePageState extends State<CreateNotePage> {
  // Controllers pour les champs de texte
  final TextEditingController _titreController = TextEditingController();
  final TextEditingController _contenuController = TextEditingController();

  // Liste des couleurs disponibles
  final List<String> _couleurs = [
    '#FFE082', // jaune
    '#FFAB91', // orange
    '#A5D6A7', // vert
    '#90CAF9', // bleu
    '#CE93D8', // violet
    '#EF9A9A', // rouge
  ];

  // Couleur selectionnee (par defaut la premiere)
  String _couleurChoisie = '#FFE082';

  @override
  void initState() {
    super.initState();
    // Si on modifie une note, on pre-remplit les champs
    if (widget.noteExistante != null) {
      _titreController.text = widget.noteExistante!.titre;
      _contenuController.text = widget.noteExistante!.contenu;
      _couleurChoisie = widget.noteExistante!.couleur;
    }
  }

  @override
  void dispose() {
    // Liberer les controllers quand on quitte la page
    _titreController.dispose();
    _contenuController.dispose();
    super.dispose();
  }

  // Convertir hex en Color
  Color _hexToColor(String hex) {
    hex = hex.replaceAll('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  // Sauvegarder la note
  void _sauvegarder() {
    // Validation : le titre ne doit pas etre vide
    if (_titreController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Le titre ne peut pas etre vide')),
      );
      return;
    }

    // Creation de l'objet Note
    final note = Note(
      // Si on modifie, on garde le meme id, sinon on cree un nouveau
      id: widget.noteExistante?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      titre: _titreController.text.trim(),
      contenu: _contenuController.text.trim(),
      couleur: _couleurChoisie,
      dateCreation:
          widget.noteExistante?.dateCreation ?? DateTime.now(),
      dateModification:
          widget.noteExistante != null ? DateTime.now() : null,
    );

    // Retourner la note a la page precedente
    Navigator.pop(context, note);
  }

  @override
  Widget build(BuildContext context) {
    final modeModification = widget.noteExistante != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(modeModification ? 'Modifier Note' : 'Nouvelle Note'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CHAMP TITRE
            TextField(
              controller: _titreController,
              maxLength: 60,
              decoration: const InputDecoration(
                labelText: 'Titre de la note',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.edit),
              ),
            ),
            const SizedBox(height: 16),

            // CHAMP CONTENU (multi-lignes)
            TextField(
              controller: _contenuController,
              minLines: 4,
              maxLines: 10,
              decoration: const InputDecoration(
                labelText: 'Contenu...',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 20),

            // SELECTEUR DE COULEUR
            const Text(
              'Couleur :',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _couleurs.map((hex) {
                final estChoisie = _couleurChoisie == hex;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _couleurChoisie = hex;
                    });
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _hexToColor(hex),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: estChoisie ? Colors.black : Colors.grey,
                        width: estChoisie ? 3 : 1,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),

            // BOUTON SAUVEGARDER
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _sauvegarder,
                icon: const Icon(Icons.save),
                label: const Text('Sauvegarder'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
