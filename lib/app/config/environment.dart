import 'package:flutter/material.dart';

import 'constants.dart';

/// Environment where app is execute
@immutable
class Environment {
  const Environment._({
    required this.appId,
    required this.appName,
    required this.apiBaseUrl,
    required this.internal,
    required this.baseUrl,
    required this.name,
  });

  factory Environment.staging() {
    return const Environment._(
      appId: 'cm.toke.clock',
      appName: 'Toke - Clock+',
      apiBaseUrl: Constants.apiBaseUrlDev,
      baseUrl: Constants.baseUrlDev,
      internal: true,
      name: 'Staging',
    );
  }

  factory Environment.production() {
    return const Environment._(
      appId: 'cm.toke.clock',
      appName: 'Toke - Clock',
      apiBaseUrl: Constants.baseUrlDev,
      baseUrl: Constants.baseUrlDev,
      internal: true,
      name: 'Production',
    );
  }
  final String appId;
  final String appName;
  final String apiBaseUrl;
  final String baseUrl;
  final bool internal;
  final String name;

  /// List of environments
  static List<Environment> values() {
    return [Environment.staging(), Environment.production()];
  }

  @override
  bool operator ==(Object other) {
    if (other is Environment) {
      if (name == other.name &&
          appId == other.appId &&
          appName == other.appName &&
          internal == other.internal) {
        return true;
      } else {
        return false;
      }
    } else {
      return false;
    }
  }

  @override
  int get hashCode => name.hashCode;
}
