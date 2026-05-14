class Endpoints {
  Endpoints._();

  static const String baseUrl = 'https://api.example.com';
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  static const String leaderboard = '/leaderboard';
  static const String home = '/home';
  static const String community = '/community/news';
  static const String mapLocations = '/map/locations';
}
