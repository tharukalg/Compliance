import 'package:compliance/Core/Locale_provider/locale_provider.dart';
import 'package:compliance/pages/checklist/views/checklist_screen.dart';
import 'package:compliance/pages/employee/Blocs/employee_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:compliance/l10n/gen/app_localizations.dart';
import 'package:compliance/pages/employee/views/custom_keypad.dart';
import 'package:compliance/pages/employee/views/info_panel.dart';
import 'package:compliance/utils/app_color.dart';
import 'package:compliance/utils/my_widgets.dart';

// 1. Add Provider Imports
import 'package:provider/provider.dart';


class SecurityOfficerScreen extends StatelessWidget {
  const SecurityOfficerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EmployeeBloc(),
      child: const SecurityOfficerView(),
    );
  }
}

class SecurityOfficerView extends StatefulWidget {
  const SecurityOfficerView({super.key});

  @override
  State<SecurityOfficerView> createState() => _SecurityOfficerViewState();
}

class _SecurityOfficerViewState extends State<SecurityOfficerView> {
  final TextEditingController _employeeNoController = TextEditingController();

  @override
  void dispose() {
    _employeeNoController.dispose();
    super.dispose();
  }

  void _handleKeyPress(String value, BuildContext context) {
    setState(() {
      if (value == 'backspace') {
        if (_employeeNoController.text.isNotEmpty) {
          _employeeNoController.text = _employeeNoController.text
              .substring(0, _employeeNoController.text.length - 1);
        }
      } else if (value == 'enter') {
        if (_employeeNoController.text.trim().isEmpty) {
          final l10n = AppLocalizations.of(context)!;
          Get.snackbar(l10n.warning, l10n.employeeNumberRequired,
              colorText: Colors.white, backgroundColor: Colors.blue);
        } else {
          context
              .read<EmployeeBloc>()
              .add(SearchEmployee(_employeeNoController.text.trim()));
        }
      } else {
        _employeeNoController.text += value;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: BlocConsumer<EmployeeBloc, EmployeeState>(
        listener: (context, state) {
          if (state is EmployeeError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                    state.message,
                    style: const TextStyle(color: Colors.white)
                ),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
                margin: const EdgeInsets.all(10),
                duration: const Duration(seconds: 3),
              ),
            );
            _employeeNoController.clear();
          }

          if (state is EmployeeLoaded) {
            final employeeIdToPass = _employeeNoController.text;
            _employeeNoController.clear();

            Navigator.push(
              context,
              PageRouteBuilder(
                transitionDuration: const Duration(milliseconds: 500),
                reverseTransitionDuration: const Duration(milliseconds: 500),
                pageBuilder: (context, animation, secondaryAnimation) => ChecklistScreen(
                  firstName: state.firstName,
                  lastName: state.lastName,
                  employeeId: employeeIdToPass,
                  callingName: state.callingName,
                ),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  const begin = Offset(1.0, 0.0);
                  const end = Offset.zero;
                  const curve = Curves.easeOutQuart;

                  var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                  var offsetAnimation = animation.drive(tween);

                  return SlideTransition(
                    position: offsetAnimation,
                    child: FadeTransition(
                      opacity: animation,
                      child: child,
                    ),
                  );
                },
              ),
            );
          }
        },
        builder: (context, state) {
          bool isLoading = state is EmployeeLoading;

          return Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.white, AppColors.whitegrey],
              ),
            ),
            child: Row(
              children: [
                const InfoPanel(),

                // --- RIGHT SIDE CONTAINER START ---
                Container(
                  width: MediaQuery.of(context).size.width * 0.5,
                  color: AppColors.white,
                  // Use Stack to overlay the button on top of the content
                  child: Stack(
                    children: [

                      // 1. The Language Toggle (Top Right)
                      Positioned(
                        top: 30, // Adjust vertical padding
                        right: 30, // Adjust horizontal padding
                        child: Consumer<LocaleProvider>(
                          builder: (context, provider, child) {
                            final isEnglish = provider.locale.languageCode == 'en';
                            return TextButton.icon(
                              onPressed: () {
                                provider.toggleLocale();
                              },
                              icon: Icon(
                                  Icons.language,
                                  color: Theme.of(context).primaryColor
                              ),
                              label: Text(
                                isEnglish ? 'SI' : 'EN', // Shows target language
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.grey.shade100,
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              ),
                            );
                          },
                        ),
                      ),

                      // 2. The Main Keypad Content (Centered)
                      Align(
                        alignment: Alignment.center,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 80),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              myTextField(
                                iconPath: 'assets/employee_icon.jpg',
                                hintText: '',
                                controller: _employeeNoController,
                                keyboardType: TextInputType.none,
                              ),
                              const SizedBox(height: 10),
                              CustomKeypad(
                                isLoading: isLoading,
                                onKeyPress: (val) => _handleKeyPress(val, context),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // --- RIGHT SIDE CONTAINER END ---
              ],
            ),
          );
        },
      ),
    );
  }
}