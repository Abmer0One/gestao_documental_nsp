import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/controllers/documentos_controller.dart';
import 'package:liturgia_gestao_web/models/documento_model.dart';
import 'package:liturgia_gestao_web/views/documentos/widgets/documentos_grid_item.dart';

class DocumentosGrid extends StatefulWidget {
  final DocumentosController controller;
  final Function(DocumentoModel) onVerDocumento;
  final Function(DocumentoModel) onEditarDocumento;

  const DocumentosGrid({
    super.key,
    required this.controller,
    required this.onVerDocumento,
    required this.onEditarDocumento,
  });

  @override
  State<DocumentosGrid> createState() => _DocumentosGridState();
}

class _DocumentosGridState extends State<DocumentosGrid> {
  final ScrollController _scrollController = ScrollController();

  DocumentoModel? documentoSelecionado;
  bool mostrarFormularioEdicao = false;

  @override
  void initState() {
    super.initState();
    //widget.controller.carregarPagina();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 300) {
        if (widget.controller.temMais) {
          widget.controller.carregarPagina();
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final documentos = widget.controller.documentos;

        if (documentos.isEmpty) {
          return const Center(child: Text("Nenhum documento encontrado."));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.separated(
                controller: _scrollController,
                itemCount: documentos.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (_, index) {
                  return DocumentosGridItem(
                    documentoModel: documentos[index],
                    onVerDocumento: widget.onVerDocumento,
                    onDocumentoEliminado: () async {
                      // debug
                      debugPrint(
                        'onDocumentoEliminado chamado para id=${documentos[index].id}',
                      );

                      // Limpar e recarregar do início (evita duplicações)
                      try {
                        widget.controller.documentos.clear();
                        // Se o controller tem reset de paginação, chama:
                        try {
                          await widget.controller.resetPagination();
                        } catch (_) {}
                        await widget.controller.carregarPagina();
                      } catch (e) {
                        debugPrint('Erro ao recarregar documentos: $e');
                      }

                      if (mounted) {
                        setState(() {}); // garante rebuild local do Grid
                      }
                    },
                    onEditarDocumento: widget.onEditarDocumento,
                  );
                },
              ),
            ),

            // 🔽 Botões de paginação
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed:
                        widget.controller.temPaginaAnterior
                            ? () => setState(() {
                              widget.controller.irParaPaginaAnterior();
                            })
                            : null,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Anterior'),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton.icon(
                    onPressed:
                        widget.controller.temProximaPagina
                            ? () => setState(() {
                              widget.controller.irParaProximaPagina();
                            })
                            : null,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Próxima'),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
