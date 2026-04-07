part of 'admin_bloc.dart';

@immutable
sealed class AdminEvent {}

class LoadAdminData extends AdminEvent {
  final DateTime date;
  LoadAdminData(this.date);
}

class AddChecklistItem extends AdminEvent {
  final String sinhalaText;
  final String englishText;
  final String label;
  final String category;
  // NEW: Accept file bytes and name for upload
  final Uint8List imageBytes;
  final String imageName;

  AddChecklistItem({
    required this.sinhalaText,
    required this.englishText,
    required this.label,
    required this.category,
    required this.imageBytes,
    required this.imageName,
  });
}