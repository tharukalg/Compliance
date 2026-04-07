import 'package:bloc/bloc.dart';
import 'package:compliance/Core/config/supabaseService.dart';
import 'package:compliance/locator.dart';
import 'package:compliance/models/checklist_item_model.dart';

import 'package:compliance/services/checklist_repository.dart';

part 'checklist_event.dart';
part 'checklist_state.dart';

class ChecklistBloc extends Bloc<ChecklistEvent, ChecklistState> {
  final ChecklistRepository _repo = ChecklistRepository();
  final SupabaseService _supabaseService = lc<SupabaseService>();

  ChecklistBloc() : super(ChecklistLoading()) {
    on<LoadChecklistData>(_onLoadData);
    on<ToggleChecklistItem>(_onToggleItem);
    on<SubmitChecklist>(_onSubmit);
  }

  Future<void> _onLoadData(
      LoadChecklistData event,
      Emitter<ChecklistState> emit,
      ) async {
    emit(ChecklistLoading());
    try {
      final items = await _repo.getLocalData();
      final initialAnswers = {for (var item in items) item.id: false};
      emit(ChecklistLoaded(items: items, answers: initialAnswers));
    } catch (e) {
      emit(ChecklistFailure("Failed to load checklist: $e"));
    }
  }

  void _onToggleItem(
      ToggleChecklistItem event,
      Emitter<ChecklistState> emit,
      ) {
    if (state is ChecklistLoaded) {
      final currentState = state as ChecklistLoaded;
      final newAnswers = Map<int, bool>.from(currentState.answers);
      newAnswers[event.itemId] = event.isChecked;
      emit(currentState.copyWith(answers: newAnswers));
    }
  }

  Future<void> _onSubmit(
      SubmitChecklist event,
      Emitter<ChecklistState> emit,
      ) async {
    if (state is! ChecklistLoaded) return;
    final currentState = state as ChecklistLoaded;

    // 1. Show loading indicator
    emit(currentState.copyWith(isSubmitting: true));

    try {
      // 2. FIX: Convert IDs (1, 2) to Names ("Clean Nails", etc.)
      Map<String, bool> namedData = {};

      for (var item in currentState.items) {
        // Use English Title as the Key
        namedData[item.titleEn] = currentState.answers[item.id] ?? false;
      }

      final inspectionData = {
        'employee_id': event.employeeId,
        'employee_name': event.callingName,
        'checklist_data': namedData, // Sending Map<String, bool>
        'created_at': DateTime.now().toIso8601String(),
      };

      await _supabaseService.client.from('inspections').insert(inspectionData);
      emit(ChecklistSuccess("Inspection saved for ${event.callingName}"));
    } catch (e) {
      emit(ChecklistFailure("Submission Failed: $e"));
      // Revert loading state
      emit(currentState.copyWith(isSubmitting: false));
    }
  }
}