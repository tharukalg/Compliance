part of 'employee_bloc.dart';

@immutable
sealed class EmployeeState {}

final class EmployeeInitial extends EmployeeState {}

final class EmployeeLoading extends EmployeeState {}

final class EmployeeLoaded extends EmployeeState {
  final String nfcId;
  final String firstName;
  final String lastName;
  final String callingName;

  EmployeeLoaded({
    required this.nfcId,
    required this.firstName,
    required this.lastName,
    required this.callingName,
  });
}

final class EmployeeError extends EmployeeState {
  final String message;
  EmployeeError(this.message);
}