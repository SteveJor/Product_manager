import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../../../../app/config/constants.dart';
import '../../../requirement/model/xApiModel.dart';

class Security {
  static AuthClient generate(String secret, String key) {
    // timestamp en secondes
    final timestamp = (DateTime.now().millisecondsSinceEpoch ~/ 1000)
        .toString();
    final code = key + timestamp;
    // décoder secret depuis base64
    final secretBytes = base64.decode(secret);

    // HMAC-SHA256
    final hmacSha256 = Hmac(sha256, secretBytes);
    final digest = hmacSha256.convert(utf8.encode(code));

    // sortie en base64
    // return base64.encode(digest.bytes);
    return AuthClient(
      xApiKey: Constants.secretToken,
      xApiTimestamp: timestamp,
      xApiSignature: base64.encode(digest.bytes),
    );
  }

  static final result = Security.generate(
    Constants.secretKey,
    Constants.secretToken,
  );
}

void main() {
  final token = Security.generate(Constants.secretKey, Constants.secretToken);
  print('Token généré: $token');
}
