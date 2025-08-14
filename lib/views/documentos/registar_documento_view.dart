import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/views/documentos/form/documento_form.dart';

class RegistarDocumentoView extends StatelessWidget {
  const RegistarDocumentoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registar Documento')),
      body: DocumentoForm(),
    );
  }
}
