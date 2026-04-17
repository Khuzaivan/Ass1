import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import '../services/file_picker_service.dart';
import '../widgets/action_button.dart';
import '../widgets/file_preview.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final service = FilePickerService();

  FilePickerResult? result;
  String info = "Belum ada file dipilih";

  List<PlatformFile> files = [];
  PlatformFile? selectedFile;

  void setFile(FilePickerResult? res) {
    setState(() {
      result = res;

      if (res != null && res.files.isNotEmpty) {
        files = res.files;

        selectedFile = files.first;

        _updateInfo(selectedFile!);
      } else {
        _clearAll();
      }
    });
  }

  void selectFile(PlatformFile file) {
    setState(() {
      selectedFile = file;
      _updateInfo(file);
    });
  }

  void _updateInfo(PlatformFile file) {
    info =
        """
Name: ${file.name}
Size: ${file.size} bytes
Path: ${file.path}
Ext: ${file.extension}

Total Files: ${files.length}
""";
  }

  void _clearAll() {
    files = [];
    selectedFile = null;
    result = null;
    info = "Belum ada file dipilih";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("File Picker Demo"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 📦 PREVIEW UTAMA
            FilePreview(file: selectedFile, info: info),

            const SizedBox(height: 12),

            // 🔥 MULTIPLE FILE PREVIEW GRID
            if (files.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "All Files (${files.length}) - Tap to Preview",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),

                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: files.map((f) {
                        final isImage =
                            f.extension == "png" ||
                            f.extension == "jpg" ||
                            f.extension == "jpeg";

                        final isSelected = selectedFile == f;

                        return GestureDetector(
                          onTap: () => selectFile(f),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 100,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? Colors.blue
                                    : Colors.grey.shade300,
                                width: isSelected ? 2 : 1,
                              ),
                              color: isSelected
                                  ? Colors.blue.shade50
                                  : Colors.white,
                            ),
                            child: Column(
                              children: [
                                isImage && f.path != null
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.file(
                                          File(f.path!),
                                          height: 60,
                                          width: 80,
                                          fit: BoxFit.cover,
                                        ),
                                      )
                                    : const Icon(
                                        Icons.insert_drive_file,
                                        size: 40,
                                        color: Colors.blue,
                                      ),

                                const SizedBox(height: 6),

                                Text(
                                  f.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 10),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

            // 🎯 BUTTON GRID (NO CHANGE)
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  ActionButton(
                    title: "Pick File",
                    icon: Icons.upload_file,
                    onTap: () async {
                      final res = await service.pickSingleFile();
                      setFile(res);
                    },
                  ),
                  ActionButton(
                    title: "Multiple",
                    icon: Icons.copy,
                    onTap: () async {
                      final res = await service.pickMultipleFiles();
                      setFile(res);
                    },
                  ),
                  ActionButton(
                    title: "Image Only",
                    icon: Icons.image,
                    onTap: () async {
                      final res = await service.pickImageFiles();
                      setFile(res);
                    },
                  ),
                  ActionButton(
                    title: "Custom Filter",
                    icon: Icons.filter_alt,
                    onTap: () async {
                      final res = await service.pickCustomFiles();
                      setFile(res);
                    },
                  ),
                  ActionButton(
                    title: "Folder",
                    icon: Icons.folder,
                    onTap: () async {
                      final path = await service.getDirectoryPath();

                      setState(() {
                        _clearAll();
                        info = "Folder:\n$path";
                      });
                    },
                  ),
                  ActionButton(
                    title: "Save File",
                    icon: Icons.save,
                    onTap: () async {
                      final path = await service.saveFile();

                      setState(() {
                        _clearAll();
                        info = "Saved:\n$path";
                      });
                    },
                  ),
                  ActionButton(
                    title: "Video Only",
                    icon: Icons.video_file,
                    onTap: () async {
                      final res = await service.pickVideoFiles();
                      setFile(res);
                    },
                  ),
                  ActionButton(
                    title: "Audio Only",
                    icon: Icons.audio_file,
                    onTap: () async {
                      final res = await service.pickAudioFiles();
                      setFile(res);
                    },
                  ),
                  ActionButton(
                    title: "Clear Temp",
                    icon: Icons.cleaning_services,
                    onTap: () async {
                      final res = await service.clearTemporaryFiles();
                      setState(() {
                        _clearAll();
                        info = "Clear temp: $res";
                      });
                    },
                  ),
                  ActionButton(
                    title: "With Compression",
                    icon: Icons.compress,
                    onTap: () async {
                      final res = await service.pickFilesWithCompression();
                      setFile(res);
                      // Tampilkan ukuran bytes jika data tersedia
                      if (res != null &&
                          res.files.isNotEmpty &&
                          res.files.first.bytes != null) {
                        final size = res.files.first.bytes!.length;
                        setState(() {
                          info += "\nUkuran data terkompresi: $size bytes";
                        });
                      } else {
                        setState(() {
                          info += "\nData tidak tersedia.";
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
