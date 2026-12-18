import 'package:flutter/material.dart';

void main() => runApp(const SavoirApp());

const navy = Color(0xFF10233F);
const green = Color(0xFF16A36A);

class SavoirApp extends StatelessWidget {
  const SavoirApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'SOLUTION DE VIE – SAVOIR',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: green),
      scaffoldBackgroundColor: const Color(0xFFF4F7FB), fontFamily: 'Arial'),
    home: const HomePage(),
  );
}

class Course {
  final String title, category, level, duration, description;
  final IconData icon;
  final List<String> lessons;
  const Course(this.title, this.category, this.level, this.duration, this.description, this.icon, this.lessons);
}

const courses = [
  Course('Les bases de l’informatique', 'Informatique', 'Débutant', '2 h 30',
    'Comprendre l’ordinateur, les fichiers, Internet et les outils essentiels.', Icons.computer,
    ['Découvrir un ordinateur', 'Comprendre les fichiers et dossiers', 'Utiliser Internet avec prudence']),
  Course('Débuter avec le numérique', 'Numérique', 'Débutant', '1 h 45',
    'Développer les bons réflexes pour apprendre et travailler avec le numérique.', Icons.phone_android,
    ['Les outils numériques', 'Créer une adresse e-mail', 'Protéger ses comptes']),
  Course('Créer son premier site web', 'Développement', 'Débutant', '3 h',
    'Découvrir le HTML et le CSS en réalisant une première page web.', Icons.code,
    ['Comment fonctionne le Web ?', 'Les bases du HTML', 'Mettre en forme avec CSS']),
  Course('Comprendre l’intelligence artificielle', 'Technologie', 'Initiation', '1 h 20',
    'Découvrir l’IA, ses limites et comment l’utiliser avec esprit critique.', Icons.auto_awesome,
    ['Qu’est-ce que l’IA ?', 'Bien formuler une demande', 'Vérifier les réponses']),
  Course('Réussir ses recherches en ligne', 'Méthodes', 'Tous niveaux', '55 min',
    'Apprendre à rechercher, comparer et vérifier les informations sur Internet.', Icons.search,
    ['Formuler une recherche', 'Comparer les sources', 'Repérer une information douteuse']),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  String query = '';
  final Set<String> completed = {};
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 760;
    final filtered = courses.where((c) => ('${c.title} ${c.category} ${c.description}').toLowerCase().contains(query.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(
        title: const Row(children: [
          CircleAvatar(backgroundColor: green, child: Icon(Icons.lightbulb, color: Colors.white)),
          SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('SOLUTION DE VIE', style: TextStyle(color: navy, fontSize: 15, fontWeight: FontWeight.w900)),
            Text('SAVOIR • APPRENDRE • ÉVOLUER', style: TextStyle(color: green, fontSize: 9, fontWeight: FontWeight.bold)),
          ]),
        ]),
      ),
      body: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1180),
        child: ListView(padding: EdgeInsets.all(wide ? 30 : 16), children: [
          Container(padding: EdgeInsets.all(wide ? 36 : 24),
            decoration: BoxDecoration(gradient: const LinearGradient(colors: [navy, Color(0xFF1D4962)]), borderRadius: BorderRadius.circular(24)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('APPRENDRE • COMPRENDRE • RÉUSSIR', style: TextStyle(color: Color(0xFF72D9A8), fontWeight: FontWeight.bold, letterSpacing: 1)),
              const SizedBox(height: 18),
              Text('Le savoir ouvre\nde nouvelles portes.', style: TextStyle(color: Colors.white, fontSize: wide ? 40 : 30, fontWeight: FontWeight.w900, height: 1.15)),
              const SizedBox(height: 12),
              const Text('Apprends des compétences utiles, gratuitement et à ton rythme.', style: TextStyle(color: Colors.white70, fontSize: 15)),
              const SizedBox(height: 20),
              const Chip(avatar: Icon(Icons.school, color: Colors.white), label: Text('Une plateforme ouverte à tous'), backgroundColor: green, labelStyle: TextStyle(color: Colors.white)),
            ]),
          ),
          const SizedBox(height: 22),
          Wrap(spacing: 12, runSpacing: 12, children: [
            _stat('5', 'Cours disponibles', Icons.menu_book),
            _stat('100 %', 'Accès gratuit', Icons.volunteer_activism),
            _stat('${completed.length}', 'Cours terminés', Icons.verified),
          ]),
          const SizedBox(height: 28),
          const Text('Explorer les formations', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: navy)),
          const SizedBox(height: 12),
          TextField(onChanged: (v) => setState(() => query = v),
            decoration: InputDecoration(hintText: 'Rechercher un cours ou une compétence...', prefixIcon: const Icon(Icons.search),
              filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none))),
          const SizedBox(height: 16),
          GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: filtered.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: wide ? 3 : (MediaQuery.sizeOf(context).width > 540 ? 2 : 1),
              crossAxisSpacing: 14, mainAxisSpacing: 14, mainAxisExtent: 240),
            itemBuilder: (_, i) {
              final c = filtered[i];
              return InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (_) => CoursePage(
                      course: c,
                      isDone: completed.contains(c.title),
                      onComplete: () => setState(() => completed.add(c.title)),
                    ),
                  ));
                },
                child: Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE6ECF2))),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    CircleAvatar(backgroundColor: const Color(0xFFE8F8EF), foregroundColor: green, child: Icon(c.icon)),
                    const SizedBox(height: 14),
                    Text(c.category.toUpperCase(), style: const TextStyle(color: green, fontSize: 10, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Text(c.title, style: const TextStyle(color: navy, fontSize: 17, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 7),
                    Expanded(child: Text(c.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.black54))),
                    Row(children: [Text(c.level, style: const TextStyle(fontSize: 11)), const Spacer(), const Icon(Icons.schedule, size: 14), const SizedBox(width: 4), Text(c.duration, style: const TextStyle(fontSize: 11))]),
                    if (completed.contains(c.title)) const Align(alignment: Alignment.centerRight, child: Icon(Icons.check_circle, color: green)),
                  ]),
                ),
              );
            }),
          const SizedBox(height: 26),
          Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(20)),
            child: const Text('Le savoir doit être accessible à tous. Avance à ton rythme : chaque nouvelle compétence est un pas vers de nouvelles possibilités.',
              style: TextStyle(color: Colors.white, fontSize: 17, height: 1.5, fontWeight: FontWeight.w600))),
          const SizedBox(height: 24),
          const Center(child: Text('© SOLUTION DE VIE – SAVOIR • Apprendre et évoluer.', style: TextStyle(color: Colors.black45, fontSize: 12))),
        ]),
      )),
    );
  }
  Widget _stat(String value, String label, IconData icon) => Container(width: 220, padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
    child: Row(children: [CircleAvatar(backgroundColor: const Color(0xFFE8F8EF), child: Icon(icon, color: green)),
      const SizedBox(width: 10), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: navy)),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.black54)),
      ])]));
}

class CoursePage extends StatefulWidget {
  final Course course;
  final bool isDone;
  final VoidCallback onComplete;
  const CoursePage({super.key, required this.course, required this.isDone, required this.onComplete});
  @override
  State<CoursePage> createState() => _CoursePageState();
}
class _CoursePageState extends State<CoursePage> {
  int current = 0;
  bool answered = false;
  @override
  Widget build(BuildContext context) {
    final c = widget.course;
    return Scaffold(appBar: AppBar(title: Text(c.title, style: const TextStyle(fontSize: 16))),
      body: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 820),
        child: ListView(padding: const EdgeInsets.all(20), children: [
          Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(20)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('PARCOURS D’APPRENTISSAGE', style: TextStyle(color: Color(0xFF72D9A8), fontWeight: FontWeight.bold)),
              const SizedBox(height: 10), Text(c.title, style: const TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w900)),
              const SizedBox(height: 8), Text(c.description, style: const TextStyle(color: Colors.white70, height: 1.5)),
            ])),
          const SizedBox(height: 22), const Text('Les leçons', style: TextStyle(fontSize: 21, color: navy, fontWeight: FontWeight.w900)),
          ...List.generate(c.lessons.length, (i) => Card(child: ListTile(
            leading: CircleAvatar(backgroundColor: const Color(0xFFE8F8EF), child: Text('${i + 1}', style: const TextStyle(color: green))),
            title: Text(c.lessons[i]), subtitle: Text(i == current ? 'Leçon sélectionnée' : 'Leçon ${i + 1}'),
            trailing: Icon(i < current ? Icons.check_circle : Icons.play_circle_outline, color: green),
            onTap: () => setState(() { current = i; answered = false; }),
          ))),
          const SizedBox(height: 16),
          Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('LEÇON ${current + 1}', style: const TextStyle(color: green, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10), Text(c.lessons[current], style: const TextStyle(fontSize: 21, color: navy, fontWeight: FontWeight.w900)),
              const SizedBox(height: 12),
              const Text('Objectif : comprendre cette notion et savoir l’expliquer avec tes propres mots. Prends le temps de lire, de faire des recherches fiables et de mettre en pratique ce que tu apprends.',
                style: TextStyle(fontSize: 15, height: 1.6)),
              const SizedBox(height: 14), const Text('À retenir', style: TextStyle(color: navy, fontWeight: FontWeight.bold)),
              const Text('Apprendre consiste à comprendre, pratiquer et vérifier ses connaissances.'),
              const Divider(height: 28),
              const Text('Mini-question : quelle est une bonne manière de vérifier que tu as compris ?', style: TextStyle(fontWeight: FontWeight.bold)),
              OutlinedButton(onPressed: () => setState(() => answered = true), child: const Text('Essayer de l’expliquer et de la pratiquer')),
              if (answered) const Text('Bonne méthode ! Reformuler et pratiquer aide à vérifier sa compréhension.', style: TextStyle(color: green, fontWeight: FontWeight.bold)),
            ])),
          const SizedBox(height: 18),
          Row(children: [
            Expanded(child: OutlinedButton(onPressed: current > 0 ? () => setState(() { current--; answered = false; }) : null, child: const Text('Précédent'))),
            const SizedBox(width: 10),
            Expanded(child: FilledButton(onPressed: () {
              if (current < c.lessons.length - 1) setState(() { current++; answered = false; });
              else { widget.onComplete(); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Bravo ! Cours terminé.'))); }
            }, child: Text(current == c.lessons.length - 1 ? 'Terminer le cours' : 'Leçon suivante'))),
          ]),
        ]),
      )),
    );
  }
}
