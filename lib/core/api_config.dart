class ApiConfig {
  // Base URL backend
  static const String baseUrl =
      'https://pp1ql7l7-3000.asse.devtunnels.ms';

  // Endpoint autentikasi
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';

  // URL lengkap login
  static String get loginUrl => '$baseUrl$loginEndpoint';

  // URL lengkap register
  static String get registerUrl => '$baseUrl$registerEndpoint';
}