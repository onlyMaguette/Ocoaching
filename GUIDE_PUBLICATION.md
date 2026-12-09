# Ocoaching : guide de compilation et de publication (Flutter 3.44.4)

## 1. Identifiant de l'application (inchangé)
- Android `applicationId` / `namespace` : **`com.ocoaching`** (celui de votre fiche Google Play).
- `MainActivity.kt` est maintenant dans `android/app/src/main/kotlin/com/ocoaching/` (le dossier
  correspond enfin au package déclaré).
- iOS : `com.retrytech.patientFlutter` (inchangé).

## 2. Numéro de version
Défini uniquement dans `android/app/build.gradle.kts`, en haut du fichier :
```kotlin
val appVersionCode = 6
val appVersionName = "6.0"
```
Avant chaque publication, augmentez `appVersionCode` (7, 8, …) et ajustez `appVersionName`.
Si la Play Console répond « Le code de version X a déjà été utilisé », mettez un nombre plus grand.

## 2 bis. Firebase
`android/app/google-services.json` est inchangé (package `com.ocoaching`), rien à régénérer.
`ios/Runner/GoogleService-Info.plist` provient d'un autre projet Firebase : à vérifier avant une publication iOS.

## 3. Prérequis sur votre PC
- Flutter **3.44.4** (Dart 3.12.2), JDK **17 ou 21** (celui d'Android Studio convient).
- Android SDK : plateforme **Android 37** (compileSdk), Build-Tools récents, NDK proposé par Flutter
  (Android Studio > SDK Manager les télécharge automatiquement au premier build).
- Versions utilisées : AGP 9.1.1, Gradle 9.3.1, Kotlin 2.4.10, google-services 4.4.4,
  minSdk 24, **targetSdk 36** (exigence Google Play depuis le 31 août 2026).

## 4. Compiler
```bash
flutter clean
flutter pub get
flutter build appbundle --release
```
Fichier à envoyer sur la Play Console : `build/app/outputs/bundle/release/app-release.aab`.

## 5. Signature (doit être la même clé que les versions précédentes)
`android/key.properties` + `android/app/upload-keystore.jks` (alias `upload`) sont conservés et
utilisés pour signer la version release. Si Play refuse l'AAB (« signé avec la mauvaise clé »),
c'est probablement `upload-keystore.jks.old` qui est la clé enregistrée : mettez son nom dans
`storeFile` de `key.properties`, ou demandez une réinitialisation de la clé d'importation dans
Play Console > Intégrité de l'appli. Gardez une copie de sauvegarde du keystore et des mots de passe :
sans eux, vous ne pourrez plus publier de mises à jour. Ne les partagez jamais publiquement.
Si le fichier `key.properties` est absent, la release est signée avec la clé de debug (refusée par Play).

## 6. Play Console (avant le 14 décembre)
1. Détails du compte : confirmer l'adresse e-mail et le numéro de téléphone.
2. Ouvrir l'application existante `com.ocoaching` > Tests et publication > Production (ou un canal
   de test) > Créer une release, envoyer l'AAB, puis compléter les déclarations demandées
   (sécurité des données, etc.) et publier la mise à jour.

## 7. Pages mémoire de 16 Ko (exigence Google Play)
- Toutes les bibliothèques natives 64 bits embarquées ont été contrôlées (Flutter 3.44,
  Agora 4.6.4, Fresco/Stripe, jni) : alignées sur 16 Ko.
- `android/app/build.gradle.kts` : `.so` non compressées (`useLegacyPackaging = false`),
  symboles natifs `FULL` inclus dans l'AAB, split ABI.
- Après chaque `flutter build appbundle --release`, la tâche Gradle `verifier16Ko` affiche
  « Compatible pages de 16 Ko : OUI », ou fait échouer le build en listant la bibliothèque fautive.
- Vérification dans la Play Console : App bundle explorer > votre version > « Taille de page mémoire ».
