import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/controllers/documentos_controller.dart';
import 'package:liturgia_gestao_web/models/categoria_documento.dart';
import 'package:liturgia_gestao_web/models/documento_model.dart';
import 'package:liturgia_gestao_web/views/documentos/form/documento_edit_form.dart';
import 'package:liturgia_gestao_web/views/documentos/form/documento_form.dart';
import 'package:liturgia_gestao_web/views/documentos/widgets/documentos_detalhes.dart';
import 'package:liturgia_gestao_web/views/documentos/widgets/documentos_grid.dart';
import 'package:liturgia_gestao_web/views/documentos/widgets/documentos_grid_header.dart';
import 'package:liturgia_gestao_web/views/documentos/widgets/documentos_header.dart';
import 'package:liturgia_gestao_web/widgets/sidebar_menu.dart';
import 'package:liturgia_gestao_web/routes/app_routes.dart';

class DocumentosView extends StatefulWidget {
  const DocumentosView({super.key});

  @override
  State<DocumentosView> createState() => _DocumentosViewState();
}

class _DocumentosViewState extends State<DocumentosView> {
  DocumentoModel? documentoSelecionado;
  CategoriaDocumento? categoriaSelecionada;
  String termoPesquisa = '';
  bool mostrarFormulario = false;
  bool mostrarFormularioEdicao = false;
  final ScrollController _scrollController = ScrollController();

  final DocumentosController _controller = DocumentosController();

  @override
  void initState() {
    super.initState();
    _controller.carregarPagina();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 300) {
        if (_controller.temMais) {
          _controller.carregarPagina();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      body: Row(
        children: [
          // Sidebar
          const SidebarMenu(currentRoute: AppRoutes.documentos),

          // Conteúdo principal
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Documentos",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Organize seus documentos no sistema conforme as necessidades da liturgia.",
                            ),
                          ],
                        ),
                        ElevatedButton.icon(
                          icon: Icon(
                            !mostrarFormulario ? Icons.add : Icons.list,
                          ),
                          label: Text(
                            !mostrarFormulario
                                ? "Registar Documento"
                                : "Listar Documentos",
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo[700],
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            setState(() {
                              mostrarFormulario = !mostrarFormulario;
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  Divider(height: 50),

                  // Aqui o conteúdo depende do estado
                  if (mostrarFormulario)
                    DocumentoForm()
                  else if (mostrarFormularioEdicao &&
                      documentoSelecionado != null)
                    DocumentoEditForm(
                      documento: documentoSelecionado!,
                      onCancel: () {
                        setState(() {
                          mostrarFormularioEdicao = false;
                          documentoSelecionado = null;
                        });
                      },
                    )
                  else if (documentoSelecionado != null)
                    DocumentoDetalhesPage(
                      documento: documentoSelecionado!,
                      onVoltar: () {
                        _controller.carregarPagina();
                        setState(() {
                          documentoSelecionado = null;
                        });
                      },
                    )
                  else ...[
                    DocumentosHeader(controller: _controller),
                    const DocumentosGridHeader(),
                    Expanded(
                      child: DocumentosGrid(
                        controller: _controller,
                        onVerDocumento: (doc) {
                          setState(() {
                            documentoSelecionado = doc;
                          });
                        },
                        onEditarDocumento: (doc) {
                          setState(() {
                            documentoSelecionado = doc;
                            mostrarFormularioEdicao = true;
                          });
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Painel lateral direito (simples)
          _buildRightPanel(),
        ],
      ),
    );
  }

  Widget _buildRightPanel() {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          bottomLeft: Radius.circular(40),
        ),
      ),
      child:
          documentoSelecionado != null
              ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Outros Documentos",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _controller.documentos.length,
                      itemBuilder: (context, index) {
                        final doc = _controller.documentos[index];
                        return InkWell(
                          onTap: () {
                            setState(() {
                              documentoSelecionado = doc;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // 📷 Capa do documento
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.network(
                                    "https://scontent.flad8-1.fna.fbcdn.net/v/t39.30808-6/279012937_117559500921020_636407872746803587_n.jpg?_nc_cat=104&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeElXffPl0uH8YaKDCr1DWGmtxHnRH3o7qy3EedEfejurDyymSE82lFQr0P1M8pQWX-O8H9g26ZrCcReocxLDlKk&_nc_ohc=FApYc93DfOIQ7kNvwGkPnWI&_nc_oc=AdlNI4CteLq7_NgEbvNDcY_XXguiOQxNGsJYPs5RGxNNw3KUNrFJdXUmUPULoZLw5QI&_nc_zt=23&_nc_ht=scontent.flad8-1.fna&_nc_gid=4UEdgwYc_qyrX17nsPYU0w&oh=00_AfU7CJzP-rrzlsDhYUHutmd0CFCH3PAC8glfWooM9ulrCA&oe=68A0C5B6",
                                    width: 100,
                                    height: 130,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        width: 100,
                                        height: 130,
                                        color: Colors.grey[300],
                                        child: const Icon(
                                          Icons.insert_drive_file,
                                          size: 40,
                                          color: Colors.grey,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(height: 6),
                                // 📝 Título do documento
                                Text(
                                  doc.titulo,
                                  maxLines: 2,
                                  textAlign: TextAlign.center,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontWeight:
                                        doc.id == documentoSelecionado?.id
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                    color:
                                        doc.id == documentoSelecionado?.id
                                            ? Colors.indigo
                                            : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              )
              : Column(
                children: [
                  Icon(
                    mostrarFormulario ? Icons.upload_file : Icons.list,
                    size: 40,
                    color: Colors.indigo,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    mostrarFormulario
                        ? "Dica: Preencha todos os campos obrigatórios e escolha um arquivo PDF para envio."
                        : "Dica: Organize os documentos por categoria para facilitar o acesso.",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
    );
  }
}
