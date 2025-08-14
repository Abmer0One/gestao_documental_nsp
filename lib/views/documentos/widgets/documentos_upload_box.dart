import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class DocumentosUploadBox extends StatelessWidget {
  final Function(File file) onFileSelected;

  const DocumentosUploadBox({required this.onFileSelected});

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      color: Colors.grey,
      strokeWidth: 1.5,
      dashPattern: [6, 3],
      child: Container(
        padding: EdgeInsets.all(24),
        width: double.infinity,
        child: Column(
          children: [
            Icon(Icons.upload_file, size: 40, color: Colors.deepPurple),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: _selecionarArquivo,
              child: Text("Choose file"),
            ),
            Text("or drag file here"),
          ],
        ),
      ),
    );
  }

  void _selecionarArquivo() {
    // trigger picker
  }
}
