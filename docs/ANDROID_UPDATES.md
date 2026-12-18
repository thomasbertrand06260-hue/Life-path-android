# Mises à jour Android de LIFE PATH (gratuites)

LIFE PATH vérifie les publications GitHub Releases au démarrage et depuis le bouton **MAJ**. Quand une version plus récente est publiée, le jeu ouvre la page de téléchargement GitHub. Android demande toujours à l'utilisateur de confirmer l'installation d'un APK téléchargé depuis l'extérieur du Play Store.

## Configuration obligatoire, une seule fois

Les mises à jour Android par-dessus une installation existante exigent que toutes les APK utilisent exactement la même clé de signature. Ne perdez jamais cette clé et ne la publiez jamais dans le dépôt.

1. Créez une clé privée de publication sur un ordinateur de confiance :

   ```bash
   keytool -genkeypair -v -keystore life-path-release.keystore -alias lifepath -keyalg RSA -keysize 2048 -validity 10000
   ```

2. Encodez le fichier en Base64 :
   - Linux/macOS : `base64 -w 0 life-path-release.keystore`
   - macOS si `-w` n'est pas reconnu : `base64 life-path-release.keystore | tr -d '\\n'`
   - Windows PowerShell : `[Convert]::ToBase64String([IO.File]::ReadAllBytes("life-path-release.keystore"))`

3. Dans GitHub, ouvrez **Settings → Secrets and variables → Actions → New repository secret** et créez ces trois secrets :
   - `ANDROID_KEYSTORE_BASE64` : contenu Base64 complet.
   - `ANDROID_KEY_ALIAS` : alias choisi (ex. `lifepath`).
   - `ANDROID_KEYSTORE_PASSWORD` : mot de passe du keystore.

4. Conservez une copie sécurisée et hors ligne du keystore et de ses mots de passe. Sans eux, il sera impossible de publier des mises à jour compatibles avec l'application déjà installée.

## Publier une mise à jour

Après avoir fusionné les changements à publier dans la branche principale, créez et poussez un tag de version, par exemple :

```bash
git tag v2.2.0
git push origin v2.2.0
```

GitHub Actions compile et signe l'APK, puis crée une GitHub Release contenant `LIFE-PATH.apk`. Le jeu détecte cette nouvelle version via l'API publique des releases.

## Première installation / transition de signature

Les APK debug précédemment générées par CI peuvent avoir une signature différente de la clé de publication. Android refusera une mise à jour par-dessus une application signée avec une autre clé. Avant d'installer la première version signée de publication, sauvegardez les données du jeu. Une désinstallation peut effacer les sauvegardes locales. Après cette transition, gardez la même clé pour toutes les versions suivantes.

## Limites

- GitHub Releases et GitHub Actions sont utilisables sans frais dans les limites du forfait GitHub.
- Le contrôle de version est automatique, mais l'installation finale nécessite l'accord Android.
- Le jeu n'installe pas silencieusement les APK et ne contourne pas les protections Android.
- Le contrôle ne trouvera une nouvelle version qu'après la publication d'une GitHub Release.
