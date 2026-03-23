// Created by Jospin MAMBOU on 10/2/24, 4:13 PM
// Email websafe21@gmail.com
// Copyright (c) 2024, All rights reserved

import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';

class JwtHelper {
  static String encode({
    required Map<String, dynamic> payload,
    required String issuer,
    Duration? expiresIn,
    Duration? notBefore,
  }) {
    final jwt = JWT(payload, issuer: issuer);

    return jwt.sign(SecretKey(''), expiresIn: expiresIn, notBefore: notBefore);
  }

  static Map<String, dynamic> decode({required String token}) {
    try {
      final jwtDecode = JWT.decode(token);
      return jwtDecode.payload as Map<String, dynamic>;
    } on JWTExpiredException {
      throw JWTExpiredException();
    } on JWTException catch (ex) {
      throw Exception("invalid");
    }
  }
}
