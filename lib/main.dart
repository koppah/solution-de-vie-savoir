import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  final List<Course> allCourses = [...courses];
  @override void initState() { super.initState(); _loadProgress(); }
  Future<void> _loadProgress() async { final p = await SharedPreferences.getInstance(); final saved = p.getStringList('savoir_completed') ?? []; final extra = p.getString('savoir_extra_courses'); if (extra != null) { try { final items = jsonDecode(extra) as List; allCourses.addAll(items.map((e) => Course(e['title'], e['category'], e['level'], e['duration'], e['description'], Icons.menu_book, (e['lessons'] as List).cast<String>()))); } catch (_) {} } if (mounted) setState(() { completed.addAll(saved); }); }
  Future<void> _saveProgress() async { final p = await SharedPreferences.getInstance(); await p.setStringList('savoir_completed', completed.toList()); await p.setString('savoir_extra_courses', jsonEncode(allCourses.skip(courses.length).map((c) => {'title':c.title,'category':c.category,'level':c.level,'duration':c.duration,'description':c.description,'lessons':c.lessons}).toList())); }
  Future<void> _addCourse() async { final title=TextEditingController(), category=TextEditingController(text:'Général'), description=TextEditingController(), lesson1=TextEditingController(), lesson2=TextEditingController(); final ok=await showDialog<bool>(context:context,builder:(d)=>AlertDialog(title:const Text('Ajouter un cours'),content:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[TextField(controller:title,decoration:const InputDecoration(labelText:'Titre')),TextField(controller:category,decoration:const InputDecoration(labelText:'Catégorie')),TextField(controller:description,decoration:const InputDecoration(labelText:'Description')),TextField(controller:lesson1,decoration:const InputDecoration(labelText:'Leçon 1')),TextField(controller:lesson2,decoration:const InputDecoration(labelText:'Leçon 2'))])),actions:[TextButton(onPressed:()=>Navigator.pop(d,false),child:const Text('Annuler')),FilledButton(onPressed:()=>Navigator.pop(d,true),child:const Text('Enregistrer'))])); if(ok==true && title.text.trim().isNotEmpty && lesson1.text.trim().isNotEmpty && lesson2.text.trim().isNotEmpty){setState(()=>allCourses.add(Course(title.text.trim(),category.text.trim(),'Débutant','À ton rythme',description.text.trim(),Icons.menu_book,[lesson1.text.trim(),lesson2.text.trim()])));await _saveProgress();} }
  final Set<String> completed = {};
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 760;
    final filtered = allCourses.where((c) => ('${c.title} ${c.category} ${c.description}').toLowerCase().contains(query.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(tooltip: 'Ajouter un cours (local)', icon: const Icon(Icons.add_circle_outline), onPressed: _addCourse),
          IconButton(tooltip: 'Parcours', icon: const Icon(Icons.route), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PathwaysPage()))),
          IconButton(tooltip: 'Quiz', icon: const Icon(Icons.quiz), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizPage()))),
          IconButton(tooltip: 'Assistant pédagogique', icon: const Icon(Icons.auto_awesome), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TutorPage()))),
        ],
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
            _stat('${allCourses.length}', 'Cours disponibles', Icons.menu_book),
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
                      onComplete: () { setState(() => completed.add(c.title)); _saveProgress(); },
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
          Column(children: [
            const Center(child: Text('© SOLUTION DE VIE – SAVOIR • Apprendre et évoluer.', style: TextStyle(color: Colors.black45, fontSize: 12))),
            const SizedBox(height: 8),
            Wrap(alignment: WrapAlignment.center, children: [
              const Text('Développé par ', style: TextStyle(color: Colors.black54, fontSize: 13)),
              InkWell(onTap: () => launchUrl(Uri.parse('https://kopp17.github.io/juniordev/'), mode: LaunchMode.externalApplication), child: const Text('Junior Gnezale', style: TextStyle(color: green, fontSize: 13, fontWeight: FontWeight.bold, decoration: TextDecoration.underline))),
            ]),
          ]),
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


class PathwaysPage extends StatelessWidget {
  const PathwaysPage({super.key});
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Parcours d’apprentissage')), body: ListView(padding: const EdgeInsets.all(16), children: const [
    Text('Choisis un domaine pour organiser ton apprentissage.', style: TextStyle(fontSize: 17)),
    SizedBox(height: 12),
    Card(child: ListTile(leading: Icon(Icons.computer), title: Text('Informatique'), subtitle: Text('Commence par les bases, les fichiers et Internet.'))),
    Card(child: ListTile(leading: Icon(Icons.code), title: Text('Développement web'), subtitle: Text('Découvre le fonctionnement du Web, HTML et CSS.'))),
    Card(child: ListTile(leading: Icon(Icons.auto_awesome), title: Text('Technologie et IA'), subtitle: Text('Comprends les usages et les limites de l’intelligence artificielle.'))),
    Card(child: ListTile(leading: Icon(Icons.search), title: Text('Méthodes de recherche'), subtitle: Text('Apprends à comparer et vérifier les sources.'))),
  ]));
}

class QuizPage extends StatefulWidget { const QuizPage({super.key}); @override State<QuizPage> createState() => _QuizPageState(); }
class _QuizPageState extends State<QuizPage> {
  final questions = const [
    ['Quel langage structure une page web ?', 'CSS', 'HTML', 'SQL'],
    ['Que faut-il vérifier avant de partager une information ?', 'La source', 'Seulement le titre', 'Le nombre de commentaires'],
    ['Quelle pratique renforce la sécurité d’un compte ?', 'Partager son code', 'Réutiliser le même mot de passe', 'Activer la double authentification'],
  ];
  final answers = const [1, 0, 2]; int index = 0, score = 0; int? selected; bool finished = false;
  @override Widget build(BuildContext context) {
    if (finished) return Scaffold(appBar: AppBar(title: const Text('Résultat du quiz')), body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text('$score / ${questions.length}', style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold)), const Text('Quiz terminé !'), FilledButton(onPressed: () => setState(() { index=0; score=0; selected=null; finished=false; }), child: const Text('Recommencer'))])));
    final q = questions[index];
    return Scaffold(appBar: AppBar(title: const Text('Quiz général')), body: ListView(padding: const EdgeInsets.all(20), children: [Text('Question ${index+1} sur ${questions.length}'), const SizedBox(height: 14), Text(q[0], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), for (int i=1; i<=3; i++) Card(child: RadioListTile<int>(value:i-1, groupValue:selected, title:Text(q[i]), onChanged:selected==null ? (v)=>setState(()=>selected=v) : null)), FilledButton(onPressed:selected==null ? null : () { if(selected==answers[index]) score++; setState(() { if(index<questions.length-1) { index++; selected=null; } else { finished=true; } }); }, child: Text(index==questions.length-1 ? 'Voir le résultat' : 'Suivant'))]));
  }
}

class TutorPage extends StatefulWidget { const TutorPage({super.key}); @override State<TutorPage> createState()=>_TutorPageState(); }
class _TutorPageState extends State<TutorPage> {
  final input=TextEditingController(); final messages=<String>['Bonjour ! Pose une question sur le numérique, le Web ou l’informatique.'];
  String answer(String q) { final s=q.toLowerCase(); if(s.contains('html')) return 'HTML sert à structurer le contenu d’une page web.'; if(s.contains('css')) return 'CSS sert à mettre en forme une page : couleurs, polices et disposition.'; if(s.contains('mot de passe')) return 'Utilise un mot de passe long et unique et active la double authentification.'; if(s.contains('ia')) return 'Une IA peut aider à apprendre, mais ses réponses doivent être vérifiées.'; if(s.contains('internet')) return 'Internet est un réseau mondial ; le Web permet de consulter des pages avec un navigateur.'; return 'Découpe ta question en étapes, consulte une source fiable et essaie de reformuler avec tes propres mots. Cette aide est guidée et hors ligne : elle n’est pas encore connectée à une IA.'; }
  void send(){final q=input.text.trim(); if(q.isEmpty)return; setState((){messages.add('Toi : '+q); messages.add('Assistant : '+answer(q)); input.clear();});}
  @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Assistant pédagogique')),body:Column(children:[const Padding(padding:EdgeInsets.all(10),child:Text('Assistant guidé hors ligne • Vérifie les informations importantes.')),Expanded(child:ListView(padding:const EdgeInsets.all(12),children:messages.map((m)=>Card(child:Padding(padding:const EdgeInsets.all(12),child:Text(m)))).toList())),SafeArea(child:Padding(padding:const EdgeInsets.all(10),child:Row(children:[Expanded(child:TextField(controller:input,onSubmitted:(_)=>send(),decoration:const InputDecoration(hintText:'Ta question...',border:OutlineInputBorder()))),IconButton(onPressed:send,icon:const Icon(Icons.send))]))) ]));
}
