# LIFE PATH — Android

Base Godot 4 du jeu de simulation de vie LIFE PATH.

## État du projet
- Application en orientation portrait, interface sombre.
- Départ à la naissance (0 an), progression annuelle contrôlée par le joueur.
- Sauvegarde locale de la partie.
- Premières activités, métiers, revenus annuels et choix de logement.
- Export Android ARM64 en APK de débogage préparé avec GitHub Actions.

## Lancer le jeu
Ouvrir le dépôt dans Godot 4.3 et lancer la scène principale `scenes/main.tscn`.

## Générer l'APK
Le workflow `.github/workflows/android-apk.yml` se lance à chaque push sur la branche principale ou manuellement depuis l'onglet **Actions**. Une fois terminé, récupérer `LIFE-PATH-Android-debug` dans les artefacts du workflow.

## Limites actuelles
Ceci est une première base jouable, pas encore le jeu complet décrit dans la feuille de route. Les relations avancées, les entreprises indépendantes, le patrimoine, les générations et le multijoueur restent à développer. Le premier APK devra être compilé et testé sur un téléphone avant d'être considéré comme validé.
