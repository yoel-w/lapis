import 'dart:io';

import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

class FakePathProviderPlatform extends PathProviderPlatform {
  FakePathProviderPlatform(this.directory);

  final Directory directory;

  @override
  Future<String?> getApplicationDocumentsPath() async => directory.path;
}

/// Points path_provider at a fresh temp directory and returns it. Callers
/// should delete the directory in `tearDown`.
Directory setUpFakePathProvider() {
  final dir = Directory.systemTemp.createTempSync('lapis_test_');
  PathProviderPlatform.instance = FakePathProviderPlatform(dir);
  return dir;
}
