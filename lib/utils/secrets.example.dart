// Modèle : copiez ce fichier en « secrets.dart » et remplacez les valeurs.
//
// Ce fichier contient des identifiants privés : il est exclu de git (.gitignore)
// pour que GitHub (push protection) n'en bloque plus l'envoi.
// Si vous clonez le projet ailleurs : copiez secrets.example.dart en secrets.dart
// et renseignez vos propres valeurs.
class Secrets {
  Secrets._();

  // Infobip (envoi des e-mails de confirmation)
  static const String infobipApiKey = 'VOTRE_CLE_INFOBIP';
  static const String infobipBaseUrl = 'https://VOTRE-SOUS-DOMAINE.api.infobip.com';

  // Twilio (envoi des SMS de confirmation)
  static const String twilioAccountSid = 'ACxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx';
  static const String twilioAuthToken = 'VOTRE_AUTH_TOKEN_TWILIO';
  static const String twilioPhoneNumber = '+10000000000';
}
