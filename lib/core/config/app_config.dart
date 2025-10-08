import 'package:shared_preferences/shared_preferences.dart';

class AppConfig {
  static final AppConfig _instance = AppConfig._internal();
  static AppConfig get instance => _instance;
  
  AppConfig._internal();

  late String apiBaseUrl;
  late String stripePublishableKey;
  
  Future<void> load() async {
    // En production, charger depuis un fichier .env ou variables d'environnement
    // Pour l'instant, utiliser des valeurs par défaut
    const String defaultApiUrl = String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'http://localhost:3000',
    );
    
    const String defaultStripeKey = String.fromEnvironment(
      'STRIPE_PUBLISHABLE_KEY',
      defaultValue: '',
    );
    
    apiBaseUrl = defaultApiUrl;
    stripePublishableKey = defaultStripeKey;
    
    // Charger depuis SharedPreferences si disponible
    final prefs = await SharedPreferences.getInstance();
    apiBaseUrl = prefs.getString('api_base_url') ?? apiBaseUrl;
  }
  
  Future<void> setApiBaseUrl(String url) async {
    apiBaseUrl = url;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('api_base_url', url);
  }
}

