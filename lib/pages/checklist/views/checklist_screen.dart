import 'dart:io';
import 'package:compliance/Core/Locale_provider/locale_provider.dart';
import 'package:compliance/l10n/gen/app_localizations.dart';

import 'package:compliance/models/checklist_item_model.dart';
import 'package:compliance/pages/checklist/Blocs/checklist_bloc.dart';
import 'package:compliance/pages/checklist/views/checklist_item_card.dart';
import 'package:compliance/pages/employee/views/employee.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChecklistScreen extends StatelessWidget {
  final String firstName;
  final String lastName;
  final String employeeId;
  final String callingName;

  const ChecklistScreen({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.employeeId,
    required this.callingName,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChecklistBloc()..add(LoadChecklistData()),
      child: _ChecklistView(
        employeeId: employeeId,
        callingName: callingName,
      ),
    );
  }
}

class _ChecklistView extends StatefulWidget {
  final String employeeId;
  final String callingName;

  const _ChecklistView({
    required this.employeeId,
    required this.callingName,
  });

  @override
  State<_ChecklistView> createState() => _ChecklistViewState();
}

class _ChecklistViewState extends State<_ChecklistView> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentLocale = Localizations.localeOf(context).languageCode;

    return BlocConsumer<ChecklistBloc, ChecklistState>(
      listener: (context, state) {
        if (state is ChecklistSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );

          // FIX: Custom Slide Transition restored
          Navigator.of(context).pushAndRemoveUntil(
            PageRouteBuilder(
              transitionDuration: const Duration(milliseconds: 500),
              pageBuilder: (_, __, ___) => const SecurityOfficerScreen(),
              transitionsBuilder: (_, anim, __, child) {
                const begin = Offset(-1.0, 0.0); // Slide from Left
                const end = Offset.zero;
                const curve = Curves.easeOutQuart;
                var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                return SlideTransition(
                    position: anim.drive(tween),
                    child: FadeTransition(opacity: anim, child: child));
              },
            ),
                (route) => false,
          );
        } else if (state is ChecklistFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.error),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      builder: (context, state) {
        // --- LOADING STATE ---
        if (state is ChecklistLoading) {
          return const Scaffold(
            backgroundColor: Color(0xFFF5F7FA),
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // --- LOADED STATE ---
        if (state is ChecklistLoaded) {
          final loadedState = state; // No casting needed

          final healthItems = loadedState.items.where((i) => i.category == 'health').toList();
          final dressItems = loadedState.items.where((i) => i.category == 'dress_code').toList();

          return Scaffold(
            backgroundColor: const Color(0xFFF5F7FA),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Header
                    _SlideFadeTransition(
                      animation: _controller,
                      delay: 0,
                      child: _buildCompactHeader(),
                    ),
                    const SizedBox(height: 15),

                    // SECTION 1: Health
                    if (healthItems.isNotEmpty) ...[
                      _SlideFadeTransition(
                        animation: _controller,
                        delay: 1,
                        child: _buildSectionTitle(l10n.checklistTitle),
                      ),
                      const SizedBox(height: 10),
                      _buildDynamicGrid(
                        items: healthItems,
                        answers: loadedState.answers,
                        locale: currentLocale,
                        baseDelay: 2,
                      ),
                    ],

                    const SizedBox(height: 20),

                    // SECTION 2: Dress Code
                    if (dressItems.isNotEmpty) ...[
                      _SlideFadeTransition(
                        animation: _controller,
                        delay: 4,
                        child: _buildSectionTitle(l10n.lblDressCode),
                      ),
                      const SizedBox(height: 10),
                      _buildDynamicGrid(
                        items: dressItems,
                        answers: loadedState.answers,
                        locale: currentLocale,
                        baseDelay: 5,
                      ),
                    ],

                    const SizedBox(height: 30),

                    // Submit Button
                    _SlideFadeTransition(
                      animation: _controller,
                      delay: 7,
                      child: Center(
                        child: _buildSubmitButton(loadedState.isSubmitting, l10n),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildDynamicGrid({
    required List<ChecklistItemModel> items,
    required Map<int, bool> answers,
    required String locale,
    required int baseDelay,
  }) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 6.0, // Wide ratio for horizontal cards
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return _SlideFadeTransition(
          animation: _controller,
          delay: baseDelay + (index > 2 ? 1 : 0),
          child: ChecklistItemCard(
            title: item.getLocalizedTitle(locale),
            localImagePath: item.localImagePath,
            value: answers[item.id] ?? false,
            onChanged: (val) {
              context.read<ChecklistBloc>().add(ToggleChecklistItem(item.id, val));
            },
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.0,
        color: Colors.grey.shade600,
      ),
    );
  }

  Widget _buildSubmitButton(bool isSubmitting, AppLocalizations l10n) {
    return SizedBox(
      width: 280,
      height: 45,
      child: ElevatedButton(
        onPressed: isSubmitting
            ? null
            : () {
          context.read<ChecklistBloc>().add(
            SubmitChecklist(
              employeeId: widget.employeeId,
              callingName: widget.callingName,
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        ),
        child: isSubmitting
            ? const SizedBox(
          height: 18,
          width: 18,
          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_outline, size: 18),
            const SizedBox(width: 6),
            Text(
              l10n.btnSubmit,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildCompactHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blueGrey.shade900, Colors.blueGrey.shade800],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // 1. Avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white.withOpacity(0.2),
            child: Text(
              widget.callingName.isNotEmpty ? widget.callingName[0].toUpperCase() : "?",
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          const SizedBox(width: 12),

          // 2. Employee Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.callingName,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  "ID: ${widget.employeeId}",
                  style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12),
                ),
              ],
            ),
          ),

          // 3. Language Toggle (Added Here)
          Consumer<LocaleProvider>(
            builder: (context, provider, child) {
              final isEnglish = provider.locale.languageCode == 'en';
              return Container(
                height: 35,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15), // Glassmorphism effect
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: TextButton.icon(
                  onPressed: () {
                    provider.toggleLocale();
                  },
                  icon: const Icon(
                    Icons.language,
                    color: Colors.white, // White icon for dark background
                    size: 16,
                  ),
                  label: Text(
                    isEnglish ? 'SI' : 'EN',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // White text
                      fontSize: 12,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}



// --- ANIMATION HELPER ---
class _SlideFadeTransition extends StatelessWidget {
  final Animation<double> animation;
  final int delay;
  final Widget child;

  const _SlideFadeTransition({
    required this.animation,
    required this.delay,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final start = (delay * 0.08).clamp(0.0, 1.0);
    final end = (start + 0.4).clamp(0.0, 1.0);

    return FadeTransition(
      opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: animation, curve: Interval(start, end, curve: Curves.easeOut)),
      ),
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero).animate(
          CurvedAnimation(parent: animation, curve: Interval(start, end, curve: Curves.easeOutQuart)),
        ),
        child: child,
      ),
    );
  }
}