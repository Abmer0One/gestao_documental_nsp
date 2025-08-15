import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/models/documento_model.dart';
import 'package:liturgia_gestao_web/services/document_service.dart';

class DocumentosGridItem extends StatelessWidget {
  final DocumentoModel documentoModel;
  final void Function(DocumentoModel)? onVerDocumento;
  final Future<void> Function()? onDocumentoEliminado;
  final void Function(DocumentoModel)? onEditarDocumento;

  DocumentosGridItem({
    super.key,
    required this.documentoModel,
    this.onVerDocumento,
    this.onDocumentoEliminado,
    this.onEditarDocumento,
  });
  final DocumentoService _documentoService = DocumentoService();

  String formatarData(DateTime? data) {
    if (data == null) return 'Sem data';
    final dia = data.day.toString().padLeft(2, '0');
    final mes = _nomeMes(data.month);
    final ano = data.year;
    return '$dia $mes $ano';
  }

  String _nomeMes(int mes) {
    const nomes = [
      'Jan',
      'Fev',
      'Mar',
      'Abr',
      'Mai',
      'Jun',
      'Jul',
      'Ago',
      'Set',
      'Out',
      'Nov',
      'Dez',
    ];
    return nomes[mes - 1];
  }

  /// _eliminarDocumento
  Future<void> _eliminarDocumento(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            title: const Text('Confirmar exclusão'),
            content: const Text(
              'Tem certeza que deseja excluir este documento permanentemente?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancelar'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text(
                  'Excluir',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
    );

    if (confirm != true) return;

    // Mostrar indicador de progresso
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (ctx) => const AlertDialog(
            content: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(width: 16),
                Text('Excluindo documento...'),
              ],
            ),
          ),
    );

    try {
      if (documentoModel.cloudinaryPublicId == null ||
          documentoModel.cloudinaryPublicId!.isEmpty) {
        throw Exception('ID do documento no Cloudinary não encontrado');
      }

      debugPrint(
        'PublicID a ser excluído: ${documentoModel.cloudinaryPublicId}',
      );

      await _documentoService.eliminarDocumentoImageKit(
        documentoModel.cloudinaryPublicId!,
      );
      await _documentoService.eliminarDocumentoFirestore(documentoModel.id);

      if (context.mounted) {
        Navigator.of(context).pop(); // fecha diálogo de progresso
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Documento excluído com sucesso'),
            backgroundColor: Colors.green,
          ),
        );

        // chama/espera o callback para recarregar a lista
        if (onDocumentoEliminado != null) {
          try {
            await onDocumentoEliminado!();
          } catch (e) {
            debugPrint('Erro no callback onDocumentoEliminado: $e');
          }
        }
      }
    } catch (e) {
      debugPrint('Erro detalhado na exclusão: $e');
      if (context.mounted) {
        Navigator.of(context).pop(); // fecha o diálogo de progresso
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Falha na exclusão: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final dataFormatada = formatarData(documentoModel.data);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              documentoModel.titulo,
              style: const TextStyle(fontWeight: FontWeight.w500),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              documentoModel.categoria ?? '-',
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              documentoModel.autor ?? '-',
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(flex: 2, child: Text(dataFormatada)),
          Expanded(
            flex: 2,
            child: Text(
              documentoModel.tipoFicheiro ?? '-',
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Wrap(
            spacing: 6,
            children: [
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.orange),
                tooltip: 'Editar',
                onPressed: () => onEditarDocumento?.call(documentoModel),
              ),

              IconButton(
                icon: const Icon(Icons.visibility, color: Colors.blueGrey),
                tooltip: 'Ver',
                onPressed: () => onVerDocumento?.call(documentoModel),
              ),

              IconButton(
                icon: const Icon(Icons.delete, color: Colors.redAccent),
                tooltip: 'Eliminar',
                onPressed: () => _eliminarDocumento(context),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
