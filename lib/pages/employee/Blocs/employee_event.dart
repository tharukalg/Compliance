part of 'employee_bloc.dart';

@immutable
sealed class EmployeeEvent {}

class SearchEmployee extends EmployeeEvent {
  final String employeeNumber;
  SearchEmployee(this.employeeNumber);
}