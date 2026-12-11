import 'package:flutter/foundation.dart' show kIsWeb;

class ApiConfig {
  // Chrome (Flutter web) -> localhost. Emulator Android -> 10.0.2.2
  static String get baseUrl => kIsWeb
      ? 'http://localhost/jalanyuk_api/api/'
      : 'http://10.0.2.2/jalanyuk_api/api/';
}
