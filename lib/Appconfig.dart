class AppConfig {
  final String apiBaseUrl;
  AppConfig({required this.apiBaseUrl});

  static late AppConfig instance;

  static String get baseUrl => "${instance.apiBaseUrl}";
}