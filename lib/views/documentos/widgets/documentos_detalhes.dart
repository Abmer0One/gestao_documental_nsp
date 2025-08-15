import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/models/documento_model.dart';
import 'package:liturgia_gestao_web/views/documentos/widgets/book_cover.dart';
import 'package:liturgia_gestao_web/views/documentos/widgets/book_description.dart';
import 'package:liturgia_gestao_web/views/documentos/widgets/book_info.dart';
// Import 'dart:html' only for web
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;

import 'package:url_launcher/url_launcher.dart';

class DocumentoDetalhesPage extends StatelessWidget {
  final DocumentoModel documento;
  final VoidCallback onVoltar;

  /// ✅ MÉTODO CORRIGIDO: Ver Documento
  Future<void> _verDocumento(BuildContext context) async {
    final url = documento.urlArquivo;
    debugPrint('Tentando abrir URL: $url');

    if (url == null || url.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('URL do documento não disponível.')),
      );
      return;
    }

    try {
      if (kIsWeb) {
        // Para Flutter Web, usar html.window.open diretamente
        // Adicionar parâmetros do Cloudinary para visualização inline
        String viewUrl = url;

        // Se for PDF, adicionar parâmetros para visualização inline
        if (documento.tipoFicheiro?.toLowerCase() == 'pdf') {
          // Para PDFs no Cloudinary, usar fl_attachment=false para visualização inline
          viewUrl =
              url.contains('?')
                  ? '$url&fl_attachment=false'
                  : '$url?fl_attachment=false';
        }

        // Abrir em nova aba
        html.window.open(viewUrl, '_blank');

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Documento aberto em nova aba')),
        );
      } else {
        // Para plataformas móveis (futuro)
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          throw 'Não foi possível abrir o documento';
        }
      }
    } catch (e) {
      debugPrint('Erro ao abrir documento: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao abrir documento: ${e.toString()}')),
      );
    }
  }

  /// ✅ MÉTODO CORRIGIDO: Baixar Documento

  const DocumentoDetalhesPage({
    Key? key,
    required this.documento,
    required this.onVoltar,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final coverUrl = documento.urlArquivo ?? '';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔙 Botão Voltar
          TextButton.icon(
            onPressed: onVoltar,
            icon: const Icon(Icons.arrow_back),
            label: const Text('Voltar à lista'),
          ),

          const SizedBox(height: 20),

          // 📚 Capa + info
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BookCover(coverUrl: coverUrl),
              const SizedBox(width: 20),
              Expanded(
                child: BookInfoSection(
                  title: documento.titulo,
                  author: documento.autor ?? 'Desconhecido',
                  publishedDate: documento.data.toString(),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // 📄 Descrição
          BookDescription(
            description: documento.descricao ?? 'Sem descrição disponível.',
          ),

          const SizedBox(height: 20),

          // 🔗 Abrir link
          if (documento.urlArquivo != null)
            ElevatedButton.icon(
              icon: const Icon(Icons.open_in_new),
              label: const Text('Abrir Documento'),
              onPressed: () {
                _verDocumento(context);
              },
            ),
        ],
      ),
    );
  }
}
