import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class PdfDownloadHelper {
  /// Folder aman (Play Console safe):
  /// - Android: app-specific external (…/Android/data/<pkg>/files/…)
  /// - iOS: Documents
  static Future<Directory> getProjectDirectory(String projectName) async {
    final folderName = _sanitizeFolderName(projectName);

    // Android: external app-specific (visible di file manager tertentu, no permission)
    // iOS: documents (no permission)
    final Directory baseDir = Platform.isAndroid
        ? (await getExternalStorageDirectory() ??
            await getApplicationDocumentsDirectory())
        : await getApplicationDocumentsDirectory();

    final Directory target = Directory(p.join(baseDir.path, folderName));

    if (!await target.exists()) {
      await target.create(recursive: true);
    }

    return target;
  }

  static String _sanitizeFolderName(String input) {
    final cleaned = input.trim().replaceAll(RegExp(r'[^a-zA-Z0-9 _-]'), '');
    if (cleaned.isEmpty) return 'Downloads';
    // optional: TitleCase-ish
    final normalized = cleaned.replaceAll(RegExp(r'\s+'), ' ');
    return normalized;
  }
}
// class PdfDownloadHelper {

//   static Future<Directory> getProjectDirectory(String projectName) async {

//     String cleanedInput = projectName.replaceAll(RegExp(r'[^a-zA-Z]'), '');
//     cleanedInput[0].toUpperCase() + cleanedInput.substring(1).toLowerCase();

//     Directory? downloadsDirectory;
//     if (Platform.isAndroid) {
//       downloadsDirectory = Directory('/storage/emulated/0/Download/$cleanedInput');
//     } else if (Platform.isIOS) {
//       final documentsDirectory = await getApplicationDocumentsDirectory();
//       downloadsDirectory = Directory('${documentsDirectory.path}/$cleanedInput');
//     } else {
//       throw UnsupportedError('Unsupported platform');
//     }

//     if (!await downloadsDirectory.exists()) {
//       await downloadsDirectory.create(recursive: true);
//     }

//     return downloadsDirectory;
//   }

// }
