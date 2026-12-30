class ApiConfig {
  // Base URL backend
  static const String baseUrl = 'https://pp1ql7l7-3000.asse.devtunnels.ms';

  // Endpoint autentikasi
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';

  // URL lengkap login
  static String get loginUrl => '$baseUrl$loginEndpoint';

  // URL lengkap register
  static String get registerUrl => '$baseUrl$registerEndpoint';
  static const String googleClientId = '1005183086281-s9cbs7krrd25t7kshaiuk8vv8bl641rt.apps.googleusercontent.com';

  static String get googleLoginUrl => '$baseUrl/auth/google';
}
