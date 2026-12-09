class ConstRes {
  ///------------------------ Backend urls and key ------------------------///
  static const String base = 'http://172.20.10.3/doctorio/';
  static const String itemBaseURL = '${base}public/storage/';

  //static const String privacyPolicy = '${base}privacypolicy';
  static const String privacyPolicy =
      'https://www.privacypolicies.com/live/6c93174d-f11b-4c2d-8957-9f0f032175d1';
  static const String termsOfUse = '${base}termsOfUse';
  static const String baseUrl = '${base}api/user/';
  static const String apiKey = '123';

  ///------------------------ Firebase Fcm token And Subscribe Token------------------------///
  static const String subscribeTopic = 'patient';

  ///------------------------ Agora app Id ------------------------///
  static const String agoraAppId = "75384e216cba40979b1796816cc3fe1c";

  ///------------------------ Image quality ------------------------///
  static const int imageQuality = 40;
  static const double maxWidth = 720;
  static const double maxHeight = 720;

  static const String appName = 'OCOACHING';
}
