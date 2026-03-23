import 'dart:convert';
import 'dart:io';

import 'package:cross_file/cross_file.dart';
import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../shared/service/local/generateCredential.dart';

class AudioCacheService {
  final Dio dio;

  AudioCacheService(this.dio);

  String _hash(String value) {
    return sha1.convert(utf8.encode(value)).toString();
  }

  Future<Directory> _audioDir() async {
    final dir = await getApplicationDocumentsDirectory();
    final audioDir = Directory(p.join(dir.path, 'audios'));
    if (!await audioDir.exists()) {
      await audioDir.create(recursive: true);
    }
    return audioDir;
  }

  Future<File?> getFromCache(String audioKey) async {
    final dir = await _audioDir();
    final path = p.join(dir.path, '${_hash(audioKey)}.mp3');
    final file = File(path);
    return await file.exists() ? file : null;
  }

  Future<XFile> downloadFromApi(String endpoint) async {
    final response = await dio.get(
      endpoint,
      options: Options(
        responseType: ResponseType.bytes,
        headers: {
          'x-api-key': Security.result.xApiKey,
          'x-api-signature': Security.result.xApiSignature,
          'x-api-timestamp': Security.result.xApiTimestamp,
        },
      ),
    );

    final tempDir = await getTemporaryDirectory();
    final tempPath = p.join(tempDir.path, 'audio.tmp');

    final tempFile = File(tempPath);
    await tempFile.writeAsBytes(response.data);

    return XFile(tempPath);
  }

  Future<File> saveToCache(XFile xfile, String audioKey) async {
    final dir = await _audioDir();
    final finalPath = p.join(dir.path, '${_hash(audioKey)}.mp3');
    return File(xfile.path).copy(finalPath);
  }
}
