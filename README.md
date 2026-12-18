# SOLUTION DE VIE – SAVOIR

MVP Flutter pour une plateforme éducative accessible sur Android et Web.

## Fonctionnalités du prototype
- Interface responsive mobile / ordinateur
- Catalogue de cinq cours de démonstration
- Recherche de formations
- Lecture de leçons et mini-question
- Marquage d'un cours comme terminé (mémoire de session)

## Lancer en local
```bash
flutter pub get
flutter run -d chrome
```

## Publication Web
Le workflow GitHub Actions compile l'application Flutter Web et la publie sur GitHub Pages à chaque push sur main.
Dans GitHub : Settings > Pages > Build and deployment > Source : GitHub Actions.

## Important
Cette première version est un prototype pédagogique. Les comptes utilisateurs, synchronisation cloud, administration, contenu pédagogique vérifié, sauvegarde durable de progression et assistant IA nécessitent un backend et une configuration complémentaires. Les cours inclus sont des contenus de démonstration, à enrichir et faire relire avant une diffusion éducative à grande échelle.
