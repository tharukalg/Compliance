import 'package:compliance/Core/Locale_provider/locale_provider.dart';
import 'package:compliance/l10n/l10n.dart';
import 'package:compliance/pages/Admin/views/admin_screen.dart';
import 'package:compliance/pages/employee/views/employee.dart';
import 'package:compliance/services/checklist_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // <--- Import Provider


class App extends StatelessWidget {
  final String? initialMode;

  const App({
    super.key,
    this.initialMode,
  });

  @override
  Widget build(BuildContext context) {
    // 1. Create the Provider here
    return ChangeNotifierProvider(
      create: (_) => LocaleProvider(),
      // 2. Use Consumer to listen for changes
      child: Consumer<LocaleProvider>(
        builder: (context, provider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            // 3. Bind the provider's locale to MaterialApp
            locale: provider.locale,
            theme: ThemeData(
              appBarTheme: AppBarTheme(
                backgroundColor: Theme.of(context).colorScheme.inversePrimary,
              ),
              useMaterial3: true,
            ),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,

            home: _getInitialScreen(),
          );
        },
      ),
    );
  }

  Widget _getInitialScreen() {
    final ChecklistRepository _repo = ChecklistRepository();
    if (initialMode == 'ADMIN') {
      return const AdminScreen();
    }
    return const SecurityOfficerScreen();
  }
}