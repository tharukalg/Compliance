part of 'checklist_bloc.dart';

abstract class ChecklistState {}

class ChecklistLoading extends ChecklistState {}

class ChecklistLoaded extends ChecklistState {
  final List<ChecklistItemModel> items;
  final Map<int, bool> answers;
  final bool isSubmitting; // FIX: Handling submission state here

  ChecklistLoaded({
    required this.items,
    required this.answers,
    this.isSubmitting = false,
  });

  ChecklistLoaded copyWith({
    List<ChecklistItemModel>? items,
    Map<int, bool>? answers,
    bool? isSubmitting,
  }) {
    return ChecklistLoaded(
      items: items ?? this.items,
      answers: answers ?? this.answers,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

class ChecklistSuccess extends ChecklistState {
  final String message;
  ChecklistSuccess(this.message);
}

class ChecklistFailure extends ChecklistState {
  final String error;
  ChecklistFailure(this.error);
}