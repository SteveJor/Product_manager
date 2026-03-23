class AuthClient {
  final String xApiKey;
  final String xApiTimestamp;
  final String xApiSignature;

  AuthClient({
    required this.xApiKey,
    required this.xApiTimestamp,
    required this.xApiSignature,
  });

  @override
  String toString() {
    return 'AuthClient{xApiKey: $xApiKey, xApiTimestamp: $xApiTimestamp, xApiSignature: $xApiSignature}';
  }
}
