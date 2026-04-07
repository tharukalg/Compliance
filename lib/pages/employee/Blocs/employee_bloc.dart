import 'package:api_client/api_client.dart';
import 'package:bloc/bloc.dart';
import 'package:compliance/Appconfig.dart';
import 'package:compliance/Core/config/supabaseService.dart';
import 'package:compliance/locator.dart';
import 'package:meta/meta.dart';

part 'employee_event.dart';

part 'employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
   ApiClient get _apiClient => lc<ApiClient>();
   SupabaseService get _supabaseService => lc<SupabaseService>();

  EmployeeBloc() : super(EmployeeInitial()) {
    on<SearchEmployee>((event, emit) async {
      emit(EmployeeLoading());

      String employeeNumber = event.employeeNumber;
      String paddedNumber;
      if (employeeNumber.toUpperCase().startsWith('C')) {
        String numericPart = employeeNumber.substring(1);
        paddedNumber = 'C${numericPart.padLeft(5, '0')}';
      } else {
        paddedNumber = employeeNumber.padLeft(6, '0');
      }

      try {
        final todayStart = DateTime.now().toIso8601String().substring(0, 10);

        final existingRecords = await _supabaseService.client
            .from('inspections')
            .select()
            .eq('employee_id', employeeNumber)
            .gte('created_at', '$todayStart 00:00:00')
            .lte('created_at', '$todayStart 23:59:59');

        if (existingRecords.isNotEmpty) {
          emit(
            EmployeeError(
              'Inspection already completed for $employeeNumber today!',
            ),
          );
          return;
        }

        final String url =
            '${AppConfig.baseUrl}/employee/getByEmployeeNoforSO?employee_number=$paddedNumber';
        final result = await _apiClient.getReq(url);

        if (result is DataSuccess) {
          final data = result.data?.data;

          if (data != null) {
            if (data['message'] == 'Employee not found') {
              emit(EmployeeError('Employee not found'));
            } else if (data['data'] != null &&
                data['data']['data'] is List &&
                (data['data']['data'] as List).isNotEmpty) {
              final employee = data['data']['data'][0];

              emit(
                EmployeeLoaded(
                  nfcId: (employee['employeeNfcId'] ?? 'No NFC').toString(),
                  firstName: (employee['employeeFirstName'] ?? '').toString(),
                  lastName: (employee['employeeLastName'] ?? '').toString(),
                  callingName: (employee['employeeCallingName'] ?? '')
                      .toString(),
                ),
              );
            } else {
              emit(EmployeeError('Employee not found'));
            }
          } else {
            emit(EmployeeError('Employee not found'));
          }
        } else {
          emit(
            EmployeeError(result.error?.error?.toString() ?? 'System Error'),
          );
        }
      } catch (e) {
        emit(EmployeeError('Error: $e'));
      }
    });
  }
}
