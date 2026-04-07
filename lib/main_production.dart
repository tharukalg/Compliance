import 'dart:io';
import 'package:compliance/Appconfig.dart';
import 'package:compliance/app/app.dart';
import 'package:compliance/bootstrap.dart';
import 'package:compliance/services/checklist_repository.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path/path.dart' as p;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();
  AppConfig.instance = AppConfig(apiBaseUrl: "https://api.meal.savinda.lk");

  await _requestPermissions();
  final String? savedMode = await _readLocalConfigFile();
  await bootstrap(() => App(initialMode: savedMode));
}

Future<void> _requestPermissions() async {
  if (Platform.isAndroid) {
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      await Permission.storage.request();
    }

    var manageStatus = await Permission.manageExternalStorage.status;
    if (!manageStatus.isGranted) {
      await Permission.manageExternalStorage.request();
    }
  }
}
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

Future<String?> _readLocalConfigFile() async {
  try {
    Directory? directory;

    if (Platform.isWindows) {
      directory = await getApplicationDocumentsDirectory();
    } else if (Platform.isAndroid) {

      directory = Directory('/storage/emulated/0/Documents');
    }

    if (directory != null) {
      final path = p.join(directory.path, 'app_config.txt');
      final file = File(path);

      if (await file.exists()) {
        final content = await file.readAsString();
        return content.trim();
      }
    }
  } catch (e) {
    debugPrint("Error reading config file: $e");
  }
  return null;
}