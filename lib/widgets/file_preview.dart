import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class FilePreview extends StatelessWidget {
  final PlatformFile? file;
  final String info;

  const FilePreview({
    super.key,
    required this.file,
    required this.info,
  });

  @override
  Widget build(BuildContext context) {
    bool isImage = file?.extension == "png" ||
        file?.extension == "jpg" ||
        file?.extension == "jpeg";

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          if (file != null && file!.path != null && isImage)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                File(file!.path!),
                height: 150,
                fit: BoxFit.cover,
              ),
            )
          else
            const Icon(Icons.insert_drive_file, size: 80),

          const SizedBox(height: 10),

          Text(
            info,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}