class ChecklistItemModel {
  final int id;
  final String titleEn;
  final String titleSi;
  final String remoteImageUrl;
  final String category;
  String? localImagePath;

  ChecklistItemModel({
    required this.id,
    required this.titleEn,
    required this.titleSi,
    required this.remoteImageUrl,
    required this.category,
    this.localImagePath,
  });

  // 1. UPDATED fromMap: Now looks for 'local_path' if it exists
  factory ChecklistItemModel.fromMap(Map<String, dynamic> map) {
    return ChecklistItemModel(
      id: map['id'] is int
          ? (map['id'] as int)
          : int.parse(map['id'].toString()),
      titleEn: map['english_text']?.toString() ?? '',
      titleSi: map['sinahala_text']?.toString() ?? '',
      remoteImageUrl: map['image_url']?.toString() ?? '',
      category: map['category']?.toString() ?? 'health',
      // FIX: Load the local path if we are reading from the local JSON file
      localImagePath: map['local_path']?.toString(),
    );
  }

  // 2. NEW toMap: Converts the object to JSON for saving locally
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'english_text': titleEn,
      'sinahala_text': titleSi,
      'image_url': remoteImageUrl,
      'category': category,
      'local_path': localImagePath, // IMPORTANT: Save the downloaded path
    };
  }

  String getLocalizedTitle(String localeCode) {
    if (localeCode == 'si') {
      return titleSi;
    }
    return titleEn;
  }
}