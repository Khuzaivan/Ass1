import 'package:file_picker/file_picker.dart';

class FilePickerService {
  // 1. Pick single file (default)
  Future<FilePickerResult?> pickSingleFile() async {
    return await FilePicker.platform.pickFiles();
  }

  // 2. Pick multiple files
  Future<FilePickerResult?> pickMultipleFiles() async {
    return await FilePicker.platform.pickFiles(allowMultiple: true);
  }

  // 3. Pick image files only
  Future<FilePickerResult?> pickImageFiles() async {
    return await FilePicker.platform.pickFiles(type: FileType.image);
  }

  // 4. Pick video files only
  Future<FilePickerResult?> pickVideoFiles() async {
    return await FilePicker.platform.pickFiles(type: FileType.video);
  }

  // 5. Pick audio files only
  Future<FilePickerResult?> pickAudioFiles() async {
    return await FilePicker.platform.pickFiles(type: FileType.audio);
  }

  // 6. Pick custom file types (PDF and DOC)
  Future<FilePickerResult?> pickCustomFiles() async {
    return await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );
  }

  // 7. Clear temporary files
  Future<bool?> clearTemporaryFiles() async {
    return await FilePicker.platform.clearTemporaryFiles();
  }

  // 8. Pick files with data and compression
  Future<FilePickerResult?> pickFilesWithCompression() async {
    return await FilePicker.platform.pickFiles(
      withData: true,
      compressionQuality: 50,
    );
  }

  // 9. Get directory path
  Future<String?> getDirectoryPath() async {
    return await FilePicker.platform.getDirectoryPath();
  }

  // 10. Save file
  Future<String?> saveFile() async {
    return await FilePicker.platform.saveFile(
      fileName: 'demo.txt',
      dialogTitle: 'Simpan file',
    );
  }
}
