import 'package:compliance/app/app.dart';
import 'package:compliance/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
