// Created by Jospin MAMBOU on 15/06/2023, 14:02
// Email websafe21@gmail.com
// Copyright (c) 2023, All rights reserved
// Last modified 15/06/2023, 14:02

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../extension/file_extension.dart';

class FileHelper {
  static Future<File> fromAsset(String asset, String filename) async {
    // To open from assets, you can copy them to the app storage folder, and the access them "locally"
    Completer<File> completer = Completer();

    try {
      var dir = await getApplicationDocumentsDirectory();
      File file = File("${dir.path}/$filename");
      var data = await rootBundle.load(asset);
      var bytes = data.buffer.asUint8List();
      await file.writeAsBytes(bytes, flush: true);
      completer.complete(file);
    } catch (e) {
      throw Exception('Error parsing asset file!');
    }

    return completer.future;
  }

  static Future<List<File>> savePictures({
    required List<File> pictures,
    String? directoryName = "images",
  }) async {
    final appDir = await getApplicationDocumentsDirectory();
    final imagesDir = Directory('${appDir.path}/$directoryName');
    if (!await imagesDir.exists()) {
      await imagesDir.create(recursive: true);
    }

    List<File> photoSaved = [];
    for (var i = 0; i < pictures.length; i++) {
      final originalPath = pictures[i].path;
      final extension = p.extension(originalPath);
      final photoName =
          'photo-${DateTime.now().millisecondsSinceEpoch}$extension';
      final newPath = p.join(imagesDir.path, photoName);
      photoSaved.add(
        /*await pictures[i].exists()
          ? pictures[i]
          :*/
        await pictures[i].copy(newPath),
      );
    }
    return photoSaved;
  }

  static Future<File?> readPicture({
    required String imageName,
    String? directoryName = "images",
  }) async {
    final appDir = await getApplicationDocumentsDirectory();
    final imagePath = '${appDir.path}/images/$imageName';
    final imageFile = File(imagePath);
    if (await imageFile.exists()) {
      return imageFile;
    }
    return null;
  }

  static Future<bool> deletePhotoByName({
    required String imageName,
    String? directoryName = "images",
  }) async {
    final appDir = await getApplicationDocumentsDirectory();
    final imagePath = '${appDir.path}/$directoryName/$imageName';
    final imageFile = File(imagePath);

    if (await imageFile.exists()) {
      await imageFile.delete();
      return true;
    } else {
      return false;
    }
  }

  static Future<bool> deletePhoto({required File imageFile}) async {
    if (await imageFile.exists()) {
      await imageFile.delete();
      return true;
    } else {
      return false;
    }
  }

  static Future<File> createFileOfPdfUrl({
    required String url,
    required String filename,
    Map<String, String>? headers,
  }) async {
    Completer<File> completer = Completer();

    if (kDebugMode) {
      print("Start download file from internet!");
    }
    try {
      if (kDebugMode) {
        print("url: $url");
      }
      var client = HttpClient();
      HttpClientRequest request = await client.getUrl(Uri.parse(url));
      if (headers != null) {
        headers.forEach((key, value) {
          request.headers.add(key, value);
        });
      }
      var response = await request.close();
      var bytes = await consolidateHttpClientResponseBytes(response);
      var dir = await getApplicationDocumentsDirectory();

      if (kDebugMode) {
        print("Download files");
        print("${dir.path}/$filename");
      }
      File file = File("${dir.path}/$filename");

      await file.writeAsBytes(bytes, flush: true);
      completer.complete(file);
    } catch (e) {
      throw Exception('Error parsing asset file!');
    }

    return completer.future;
  }

  static Future<Uint8List> assetToBytes(String assetPath, bool isAsset) async {
    if (isAsset) {
      ByteData data = await rootBundle.load(assetPath);
      return data.buffer.asUint8List();
    }
    return (await ByteData.view(
      File(assetPath).readAsBytesSync().buffer,
    )).buffer.asUint8List();
  }

  static Future<String?> resizeAndSaveImage({
    required File imageFile,
    required int width,
    required int height,
    required String nameOutPut,
  }) async {
    final imageBytes = await imageFile.readAsBytes();
    final originalImage = img.decodeImage(imageBytes);

    if (originalImage != null) {
      final resizedImage = img.copyResize(
        originalImage,
        width: width,
        height: height,
      );

      final appDir = await getApplicationDocumentsDirectory();
      final resizedFilePath = '${appDir.path}/${imageFile.name}.png';

      final resizedFile = File(resizedFilePath);
      await resizedFile.writeAsBytes(img.encodePng(resizedImage));

      return resizedFilePath;
    }
    return null;
  }

  static img.Image scaleImageCentered(
    img.Image source,
    int maxWidth,
    int maxHeight,
  ) {
    final double scaleX = source.width / maxWidth;
    final double scaleY = source.height / maxHeight;
    final double scale = (scaleX * source.height > maxHeight) ? scaleY : scaleX;
    final int width = (source.width * scale).round();
    final int height = (source.height * scale).round();
    return img.compositeImage(
      img.Image(width: maxWidth, height: maxHeight),
      img.copyResize(source, width: width, height: height),
      dstX: ((maxWidth - width) / 2).round(),
      dstY: ((maxHeight - height) / 2).round(),
    );
  }
}
