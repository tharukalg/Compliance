part of 'checklist_bloc.dart';

abstract class ChecklistEvent {}

class LoadChecklistData extends ChecklistEvent {}

class ToggleChecklistItem extends ChecklistEvent {
  final int itemId;
  final bool isChecked;
  ToggleChecklistItem(this.itemId, this.isChecked);
}

class SubmitChecklist extends ChecklistEvent {
  final String employeeId;
  final String callingName;

  SubmitChecklist({
    required this.employeeId,
    required this.callingName,
  });
}