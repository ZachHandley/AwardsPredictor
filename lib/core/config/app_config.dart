import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static String get appwriteEndpoint =>
      dotenv.env['APPWRITE_ENDPOINT'] ?? 'https://appwrite.blackleafdigital.com/v1';

  static String get appwriteProjectId =>
      dotenv.env['APPWRITE_PROJECT_ID'] ?? '';

  static String get stripePublishableKey =>
      dotenv.env['STRIPE_PUBLISHABLE_KEY'] ?? '';
}
