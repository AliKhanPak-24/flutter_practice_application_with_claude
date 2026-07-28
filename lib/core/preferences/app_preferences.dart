import 'package:get_storage/get_storage.dart';

const String _appEnvironmentKey = 'app_environment';
const String _apiTokenKey = 'api_token';
const String _lastVisitedPageKey = 'last_visited_page';

// Static wrapper around GetStorage for simple local key/value persistence.
class AppPreferences {
  AppPreferences._();

  static void setAppEnvKey(String value) => GetStorage().write(_appEnvironmentKey, value);
  static String? get getAppEnvKey => GetStorage().read<String>(_appEnvironmentKey);
  static void removeAppEnvKey() => GetStorage().remove(_appEnvironmentKey);

  static void setApiToken(String value) => GetStorage().write(_apiTokenKey, value);
  static String? get getApiToken => GetStorage().read<String>(_apiTokenKey);
  static void removeApiToken() => GetStorage().remove(_apiTokenKey);

  static void setLastVisitedPage(String value) => GetStorage().write(_lastVisitedPageKey, value);
  static String? get getLastVisitedPage => GetStorage().read<String>(_lastVisitedPageKey);
  static void removeLastVisitedPage() => GetStorage().remove(_lastVisitedPageKey);
}
