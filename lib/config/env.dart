import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  // Default values nếu .env không load được
  static const String _defaultApiUrl = 'http://10.0.2.2:4000';
  static const String _defaultMarketplacePath = '/api/marketplace';

  static String get apiBaseUrl {
    try {
      return dotenv.env['API_BASE_URL'] ?? _defaultApiUrl;
    } catch (e) {
      print('⚠️ Error reading API_BASE_URL: $e');
      return _defaultApiUrl;
    }
  }

  static String get marketplacePath {
    try {
      return dotenv.env['MARKETPLACE_PATH'] ?? _defaultMarketplacePath;
    } catch (e) {
      print('⚠️ Error reading MARKETPLACE_PATH: $e');
      return _defaultMarketplacePath;
    }
  }

  /// Base URL đầy đủ cho marketplace
  /// Ví dụ: http://10.0.2.2:4000/api/marketplace
  static String get marketplaceBase => '$apiBaseUrl$marketplacePath';

  /// Debug info
  static void debugPrintConfig() {
    print('🔧 API Configuration:');
    print('   - API Base URL: $apiBaseUrl');
    print('   - Marketplace Path: $marketplacePath');
    print('   - Full URL: $marketplaceBase');
  }
}