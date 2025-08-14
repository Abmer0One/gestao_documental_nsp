import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/models/categoria_documento.dart';

class UploadModal extends StatefulWidget {
  const UploadModal({super.key});

  @override
  State<UploadModal> createState() => _UploadModalState();
}

class _UploadModalState extends State<UploadModal> {
  CategoriaDocumento? categoriaSelecionada;
  final TextEditingController nomeController = TextEditingController();

  void _selecionarArquivo() {
    // TODO: Implementar seleção de arquivo
  }

  void _enviar() {
    // TODO: Implementar envio e upload
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Enviar Documento'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome do Documento (opcional)',
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<CategoriaDocumento>(
              value: categoriaSelecionada,
              hint: const Text('Selecione a categoria'),
              onChanged: (value) {
                setState(() => categoriaSelecionada = value);
              },
              items:
                  CategoriaDocumento.values.map((categoria) {
                    return DropdownMenuItem(
                      value: categoria,
                      child: Text(categoria.name),
                    );
                  }).toList(),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _selecionarArquivo,
              icon: const Icon(Icons.attach_file),
              label: const Text('Selecionar Arquivo'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(onPressed: _enviar, child: const Text('Enviar')),
      ],
    );
  }
}
