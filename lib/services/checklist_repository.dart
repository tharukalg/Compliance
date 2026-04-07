import 'dart:convert';
import 'dart:io';
import 'package:compliance/Core/config/supabaseService.dart';
import 'package:compliance/locator.dart';
import 'package:compliance/models/checklist_item_model.dart'; // Adjust path
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class ChecklistRepository {
  final _supabase = lc<SupabaseService>().client;

  // 1. CALL THIS IN MAIN.DART
  Future<void> syncChecklistData() async {
    try {
      // A. Fetch from Supabase
      final response = await _supabase
          .from('details')
          .select()
          .order('id', ascending: true);

      List<ChecklistItemModel> items = (response as List)
          .map((e) => ChecklistItemModel.fromMap(e as Map<String, dynamic>))
          .toList();

      // B. Setup Directory
      final documentDirectory = await getApplicationDocumentsDirectory();
      final imagesDirectory = Directory('${documentDirectory.path}/checklist_images');
      if (!await imagesDirectory.exists()) {
        await imagesDirectory.create(recursive: true);
      }

      // C. Download Images & Update Paths
      for (var item in items) {
        if (item.remoteImageUrl.isEmpty) continue;

        final fileName = item.remoteImageUrl.split('/').last;
        final file = File(path.join(imagesDirectory.path, fileName));

        // Only download if missing
        if (!await file.exists()) {
          try {
            final httpResponse = await http.get(Uri.parse(item.remoteImageUrl));
            if (httpResponse.statusCode == 200) {
              await file.writeAsBytes(httpResponse.bodyBytes);
            }
          } catch (e) {
            print("Download failed for ${item.titleEn}: $e");
          }
        }
        // Save the local path to the model
        item.localImagePath = file.path;
      }

      // D. Save the LIST to a JSON file
      final jsonFile = File('${documentDirectory.path}/checklist_data.json');
      final jsonString = jsonEncode(items.map((e) => e.toMap()).toList());
      await jsonFile.writeAsString(jsonString);

      print("Checklist synced and saved to ${jsonFile.path}");

    } catch (e) {
      print("Sync failed (Offline?): $e");
      // If sync fails, we just do nothing. The app will rely on old data.
    }
  }

  // 2. CALL THIS IN THE BLOC
  // 2. CALL THIS IN THE BLOC
  Future<List<ChecklistItemModel>> getLocalData() async {
    try {
      final documentDirectory = await getApplicationDocumentsDirectory();
      final jsonFile = File('${documentDirectory.path}/checklist_data.json');

      if (await jsonFile.exists()) {
        final content = await jsonFile.readAsString();

        // FIX 1: Add "as List<dynamic>" to cast the decoded JSON
        final List<dynamic> jsonList = jsonDecode(content) as List<dynamic>;

        return jsonList
            .map((e) => ChecklistItemModel.fromMap(e as Map<String, dynamic>))
            .toList();
        // FIX 2: Removed the extra .map block.
        // Your fromMap now handles 'local_path', so we don't need to do it manually here.
      }
    } catch (e) {
      print("Error reading local checklist: $e");
    }
    return []; // Return empty if no data found
  }
}