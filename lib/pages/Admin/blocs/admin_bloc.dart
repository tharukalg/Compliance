import 'dart:typed_data';
import 'package:bloc/bloc.dart';
import 'package:compliance/Core/config/supabaseService.dart';
import 'package:compliance/locator.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

part 'admin_event.dart';
part 'admin_state.dart';

class AdminBloc extends Bloc<AdminEvent, AdminState> {
  final SupabaseService _supabaseService = lc<SupabaseService>();

  AdminBloc() : super(AdminInitial()) {
    on<LoadAdminData>(_onLoadAdminData);
    on<AddChecklistItem>(_onAddChecklistItem);
  }

  Future<void> _onLoadAdminData(
      LoadAdminData event,
      Emitter<AdminState> emit,
      ) async {
    emit(AdminLoading());
    try {
      final dateStr = DateFormat('yyyy-MM-dd').format(event.date);
      final startOfDay = '$dateStr 00:00:00';
      final endOfDay = '$dateStr 23:59:59';

      final response = await _supabaseService.client
          .from('inspections')
          .select()
          .gte('created_at', startOfDay)
          .lte('created_at', endOfDay)
          .order('created_at', ascending: false);

      emit(AdminLoaded(inspections: List<Map<String, dynamic>>.from(response)));
    } catch (e) {
      emit(AdminError('Failed to load data: $e'));
    }
  }

  Future<void> _onAddChecklistItem(
      AddChecklistItem event,
      Emitter<AdminState> emit,
      ) async {
    try {
      // 1. Upload Image to Supabase Storage
      // NOTE: Ensure you have a public bucket named 'checklist_images' created in Supabase
      final String path = 'uploads/${DateTime.now().millisecondsSinceEpoch}_${event.imageName}';

      await _supabaseService.client.storage
          .from('compliance') // <--- YOUR BUCKET NAME
          .uploadBinary(path, event.imageBytes);

      // 2. Get Public URL
      final String imageUrl = _supabaseService.client.storage
          .from('compliance')
          .getPublicUrl(path);

      // 3. Save Record to DB
      await _supabaseService.client.from('details').insert({
        'sinahala_text': event.sinhalaText,
        'english_text': event.englishText,
        'lable': event.label,
        'category': event.category,
        'image_url': imageUrl, // Saved the generated link
        'created_at': DateTime.now().toIso8601String(),
      });

      emit(AdminItemSaved("Item added successfully!"));
      // Refresh list
      add(LoadAdminData(DateTime.now()));
    } catch (e) {
      emit(AdminItemError("Failed: $e"));
      print("Error adding checklist item: $e");
      // Reload to reset UI state
      add(LoadAdminData(DateTime.now()));
    }
  }
}