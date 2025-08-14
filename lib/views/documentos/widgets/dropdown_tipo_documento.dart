import 'package:flutter/material.dart';

class DropdownTipoDocumento extends StatelessWidget {
  final ValueChanged<String?> onChanged;

  const DropdownTipoDocumento({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: 'Tipo de Documento',
        border: OutlineInputBorder(),
      ),
      items: const [
        DropdownMenuItem(value: 'pdf', child: Text('PDF')),
        DropdownMenuItem(value: 'imagem', child: Text('Imagem')),
        DropdownMenuItem(value: 'audio', child: Text('Áudio')),
      ],
      onChanged: onChanged,
    );
  }
}
