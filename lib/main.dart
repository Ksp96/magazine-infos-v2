import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

/// Widget principal de l'application : configure le MaterialApp.
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Magazine',
      debugShowCheckedModeBanner: false,
      home: PageAccueil(),
    );
  }
}

/// Écran d'accueil : assemble l'image principale et les 4 widgets
/// personnalisés (PartieTitre, PartieTexte, PartieIcone, PartieRubrique).
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: Colors.lime,
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            Image(image: AssetImage('assets/images/magazineInfo.png')),
            PartieTitre(),
            PartieTexte(),
            PartieIcone(),
            PartieRubrique(),
            SizedBox(height: 20),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.lime,
        onPressed: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Tu as cliqué dessus')));
        },
        child: const Text('Click'),
      ),
    );
  }
}

/// Affiche le titre principal et le sous-titre du magazine.
class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 15),
          Text(
            'Bienvenue au Magazine Infos',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 4),
          Text(
            "Votre magazine numérique, votre source d'inspiration",
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

/// Affiche un paragraphe descriptif présentant le magazine.
class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: const Text(
        "Magazine Infos est bien plus qu'un simple magazine d'informations. "
        "C'est votre passerelle vers le monde, une source inestimable de "
        "connaissances et d'actualités soigneusement sélectionnées pour vous "
        "éclairer sur les enjeux mondiaux, la culture, la science, et même "
        "le divertissement (le jeux).",
        style: TextStyle(fontSize: 13, height: 1.4),
      ),
    );
  }
}

/// Affiche trois actions : téléphone, mail et partage.
class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 10),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ActionItem(icon: Icons.call, label: 'TEL'),
          _ActionItem(icon: Icons.mail, label: 'MAIL'),
          _ActionItem(icon: Icons.share, label: 'PARTAGE'),
        ],
      ),
    );
  }
}

/// Petit widget réutilisable pour un groupe icône + libellé.
class _ActionItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Icon(icon, color: Colors.lime),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              color: Colors.lime,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

/// Affiche deux images côte à côte pour illustrer des rubriques du magazine.
class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            child: Image(
              image: AssetImage('assets/images/rubrique1.png'),
              width: 150,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            child: Image(
              image: AssetImage('assets/images/rubrique2.png'),
              width: 150,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
