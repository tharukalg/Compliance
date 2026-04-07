import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:compliance/locator.dart';
import 'package:compliance/services/checklist_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    log('onChange(${bloc.runtimeType}, $change)');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log('onError(${bloc.runtimeType}, $error, $stackTrace)');
    super.onError(bloc, error, stackTrace);
  }
}

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };
  await dotenv.load(fileName: ".env");
  await initializeDependencies();
  try {
    await ChecklistRepository().syncChecklistData();
  } catch (e) {
    print("Startup sync warning: $e");
  }
  Bloc.observer = const AppBlocObserver();

  runApp(await builder());
}
