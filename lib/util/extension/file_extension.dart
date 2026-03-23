// Created by Jospin MAMBOU on 05/06/2023, 13:01
// Email websafe21@gmail.com
// Copyright (c) 2023, All rights reserved
// Last modified 05/06/2023, 13:01
import 'dart:io';

import 'package:path/path.dart' as p;

extension FileExtension on File {
  String get name => p.basename(path);
}
