part of 'admin_bloc.dart';

@immutable
sealed class AdminState {}

class AdminInitial extends AdminState {}

class AdminLoading extends AdminState {}

class AdminLoaded extends AdminState {
  final List<Map<String, dynamic>> inspections;
  AdminLoaded({required this.inspections});
}

class AdminError extends AdminState {
  final String message;
  AdminError(this.message);
}

class AdminItemSaving extends AdminState {}

class AdminItemSaved extends AdminState {
  final String message;
  AdminItemSaved(this.message);
}

class AdminItemError extends AdminState {
  final String error;
  AdminItemError(this.error);
}