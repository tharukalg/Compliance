import 'package:api_client/api_client.dart';
import 'package:compliance/Core/config/supabaseService.dart';
import 'package:get_it/get_it.dart';


final lc = GetIt.instance;

Future<void> initializeDependencies() async {

  final supabaseService = SupabaseService();
  await SupabaseService.init();
  lc.registerLazySingleton(() => supabaseService);
  lc.registerLazySingleton( ApiClient.new);
}