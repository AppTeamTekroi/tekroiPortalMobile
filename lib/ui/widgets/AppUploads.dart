import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UploadBox extends StatefulWidget {
  // Callers still pass this. The system photo picker replaces the in-app gallery.
  // ignore: unused_field
  final bool showPicker;
  final VoidCallback onTap;
  final VoidCallback onFileRemoved;
  final Function(File file)? onFileSelected;

  const UploadBox({
    super.key,
    required this.showPicker,
    required this.onTap,
    this.onFileSelected,
    required this.onFileRemoved,
  });

  @override
  State<UploadBox> createState() => _UploadBoxState();
}

class _UploadBoxState extends State<UploadBox> {
  File? selectedFile;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pick(ImageSource source) async {
    final pickedFile = await _picker.pickImage(
      source: source,
      requestFullMetadata: false,
    );
    if (pickedFile == null || !mounted) return;

    final file = File(pickedFile.path);
    if (!await file.exists() || !mounted) return;

    setState(() => selectedFile = file);
    widget.onFileSelected?.call(file);
  }

  Future<void> _chooseSource() async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('Photos'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _pick(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt_outlined),
                title: const Text('Camera'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _pick(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: selectedFile == null ? _chooseSource : null,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey),
        ),
        child: selectedFile == null
            ? const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.upload, size: 40, color: Colors.grey),
                  SizedBox(height: 10),
                  Text('Click to upload bill'),
                  SizedBox(height: 4),
                  Text(
                    'JPG, PNG (max 5MB)',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Image.file(
                      selectedFile!,
                      fit: BoxFit.fill,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.red),
                    onPressed: () {
                      setState(() => selectedFile = null);
                      widget.onFileRemoved();
                    },
                  ),
                ],
              ),
      ),
    );
  }
}
