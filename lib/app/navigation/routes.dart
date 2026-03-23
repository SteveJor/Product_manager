/// all new routes here
abstract class Routes {
  const Routes._();

  /// Splash Screen
  static const splashScreen = '/';

  /// Articles
  static articleDetails(id) => '/id';

  /// Settings
  static const settings = 'settings';
  static const settingsDetails = 'detail';

  /// Console
  static const console = 'console';
  static const environments = 'console-environments';
  static const logins = 'console-logins';
  static const qaConfigs = 'console-qa-configs';
}
