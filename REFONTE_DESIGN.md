# Refonte du design Ocoaching (version 8.0, versionCode 8)

Cette version modernise l'interface sans toucher aux comportements fonctionnels :
mêmes écrans, mêmes contrôleurs, mêmes appels API, mêmes textes traduits.
Les corrections de build et Google Play (Flutter 3.44.4, AGP 9, 16 Ko,
applicationId `com.ocoaching`, permissions retirées) sont conservées.

## Identité visuelle

- **Couleurs** : bleu marine du logo `#15203C` en couleur principale, dégradé
  vers `#2E3F72`, accent interactif `#4C6FFF`, fonds clairs `#F8F9FC`.
  Tout est centralisé dans `lib/utils/color_res.dart` (les anciens noms sont
  conservés, avec des alias sémantiques comme `ColorRes.brand`).
- **Typographie** : Plus Jakarta Sans (licence SIL OFL, fichier
  `assets/fonts/OFL-PlusJakartaSans.txt`), à la place de Roboto. Les noms de
  familles existants (`bold`, `medium`…) pointent vers la nouvelle police.
- **Monogramme** : l'anneau et le point du logo sont redessinés en vectoriel
  (`lib/common/brand_mark.dart`) et utilisés dans le splash, les en-têtes, le
  portefeuille et les dialogues.
- **Thème global** : `lib/utils/app_theme.dart` (Material 3, boutons, cartes,
  feuilles modales, dialogues, transitions de pages, barre d'état).

## Visuels : aucune photo décorative

- Les photos de personnes (splash, accueil, connexion, page « aucun coach »)
  sont remplacées par une **illustration vectorielle animée** aux couleurs du
  logo : anneaux concentriques, monogramme central et pastilles métier
  (coaching, agenda, échange, visio). Elle respecte le réglage « réduire les
  animations » du téléphone.
- Les 11 pictogrammes PNG hétérogènes sont remplacés par **un seul jeu
  d'icônes vectorielles arrondies** (navigation, chat, récompenses, coupon,
  menu, calendrier, appareil photo…).
- Les silhouettes par défaut sont remplacées par un **avatar vectoriel**
  sobre. Les photos réelles des coachs (fournies par l'API) restent, car elles
  servent à les identifier, mais en petits avatars arrondis : la page profil
  d'un coach affiche un en-tête marine avec avatar rond au lieu d'une photo
  plein écran, et les cartes de l'accueil mettent l'information en avant.
- Chaque **état vide** a son pictogramme (rendez-vous, messages,
  notifications, portefeuille, retraits, favoris, coachs).
- Les photos, GIF et PNG devenus inutiles sont **supprimés du projet**
  (environ 9 Mo de moins dans l'application) ; `assets/image/` et
  `assets/icon/` n'existent plus.

## Composants revus

En-têtes (retour arrondi, grand titre des onglets), bouton principal avec
dégradé et retour tactile, champs de saisie avec états d'erreur, barre de
navigation inférieure animée, cartes (coach, rendez-vous, spécialité, message,
transaction), dialogue de confirmation, messages (snackbars), chargements,
états vides, feuilles modales avec poignée.

## Écrans revus en profondeur

Splash, accueil d'authentification, connexion, mot de passe oublié,
inscription (choix du profil en cartes), accueil, spécialités, liste des
coachs, profil du coach (barre de réservation), choix de la date et de
l'heure, confirmation, rendez-vous réservé, rendez-vous, messages, profil,
portefeuille, ordonnance. Les autres écrans héritent automatiquement de la
nouvelle palette, de la police, des rayons et des en-têtes.

## Mise à jour du dépôt (PC Windows)

1. Fermer Android Studio / VS Code.
2. Remplacer le contenu du dossier du projet par celui du zip, **en gardant
   votre `lib/utils/secrets.dart` et `android/key.properties` locaux**.
3. Supprimer les anciens fichiers devenus inutiles s'ils restent dans le
   dossier : `assets/fonts/Roboto-*.ttf`, et les dossiers `assets/image/` et
   `assets/icon/` entiers.
4. `flutter clean` puis `flutter pub get`.
5. `flutter analyze` (seuls les 2 avertissements `getToken` déjà présents
   restent) et `flutter test`.
6. Tester sur un téléphone : `flutter run --release`.
7. Pousser sur GitHub (`secrets.dart` reste ignoré par `.gitignore`).
8. Pour publier : `flutter build appbundle --release` (versionCode 8,
   versionName 8.0 dans `android/app/build.gradle.kts`).
