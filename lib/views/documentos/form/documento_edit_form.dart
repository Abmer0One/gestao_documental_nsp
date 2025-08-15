import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:liturgia_gestao_web/controllers/documentos_controller.dart';
import 'package:liturgia_gestao_web/models/documento_model.dart';
import 'package:provider/provider.dart';

class DocumentoEditForm extends StatefulWidget {
  final DocumentoModel documento;
  final VoidCallback onCancel;

  const DocumentoEditForm({
    super.key,
    required this.documento,
    required this.onCancel,
  });

  @override
  State<DocumentoEditForm> createState() => _DocumentoEditFormState();
}

class _DocumentoEditFormState extends State<DocumentoEditForm> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _tituloController;
  late TextEditingController _descricaoController;
  late TextEditingController _palavraChaveController;
  late TextEditingController _grupoController;
  late TextEditingController _autorController;
  late TextEditingController _observacoesController;

  String? _permissoes;
  String? _categoria;
  String? _subcategoria;
  DateTime? _dataDocumento;
  PlatformFile? _ficheiro;
  String? _tipoFicheiro;
  bool _isLoading = false;

  final _categorias = {
    'Documentação Institucional': [
      'Estatuto',
      'Documento Oficial',
      'Regulamento Interno',
      'Ata de Reunião',
      'Relatório',
    ],
    'Comunicado': ['CEAST', 'Arquidiocesanos', 'Paroquiais', 'Internos'],
    'Formação e Referência Litúrgica': [
      'Manuais de Formação',
      'Missal Romano',
      'Lecionários',
      'Estrutura Litúrgica',
      'Roteiro da Celebração',
      'Ciclo Litúrgico',
      'Novena',
      'Retiro Espiritual',
      'Procissão',
    ],
    'Celebrativos e Pastorais': [
      'Missa Dominical',
      'Missa Semanal',
      'Vigília',
      'Celebração Mariana',
      'Festa do Padroeiro',
      'Reunião',
      'Adoração ao Santissímo',
      'Sacramentos',
    ],
    'Música Litúrgica': [
      'Cânticos Litúrgicos',
      'Melodias dos Salmos',
      'Partitura',
      'Programação de Cânticos',
      'Kamba dya Muenho',
    ],
    'Materiais de Comunicação': ['Boletins Informativos', 'Vídeo'],
    'Outros': ['Outros Documentos'],
  };

  @override
  void initState() {
    super.initState();

    _tituloController = TextEditingController(text: widget.documento.titulo);
    _descricaoController = TextEditingController(
      text: widget.documento.descricao ?? '',
    );
    _palavraChaveController = TextEditingController(
      text: widget.documento.palavraChave ?? '',
    );
    _grupoController = TextEditingController(
      text: widget.documento.grupo ?? '',
    );
    _autorController = TextEditingController(
      text: widget.documento.autor ?? '',
    );
    _observacoesController = TextEditingController(
      text: widget.documento.observacoes ?? '',
    );

    _permissoes = widget.documento.permissoes;
    _categoria = widget.documento.categoria;
    _subcategoria = widget.documento.subcategoria;
    _dataDocumento = widget.documento.data;
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _descricaoController.dispose();
    _palavraChaveController.dispose();
    _grupoController.dispose();
    _autorController.dispose();
    _observacoesController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles();
    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _ficheiro = result.files.first;
        _tipoFicheiro = _ficheiro!.extension;
      });
    }
  }

  Future<void> _salvar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      final controller = context.read<DocumentosController>();
      await controller.atualizarDocumento(
        original: widget.documento,
        id: widget.documento.id,
        titulo: _tituloController.text,
        categoria: _categoria,
        subcategoria: _subcategoria,
        descricao: _descricaoController.text,
        data: _dataDocumento,
        palavraChave: _palavraChaveController.text,
        grupo: _grupoController.text,
        autor: _autorController.text,
        permissoes: _permissoes,
        observacoes: _observacoesController.text,
        ficheiro: _ficheiro,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Documento atualizado com sucesso!')),
      );

      widget.onCancel();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao atualizar documento: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '✏️ Editar Documento',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: TextFormField(
                          controller: _tituloController,
                          decoration: const InputDecoration(
                            labelText: 'Título *',
                            border: OutlineInputBorder(),
                          ),
                          validator:
                              (value) =>
                                  value == null || value.isEmpty
                                      ? 'Campo obrigatório'
                                      : null,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 1,
                        child: DropdownButtonFormField<String>(
                          decoration: const InputDecoration(
                            labelText: 'Categoria',
                            border: OutlineInputBorder(),
                          ),
                          value: _categoria,
                          items:
                              _categorias.keys.map((cat) {
                                return DropdownMenuItem(
                                  value: cat,
                                  child: Text(cat),
                                );
                              }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _categoria = value;
                              _subcategoria = null;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 1,
                        child: DropdownButtonFormField<String>(
                          decoration: const InputDecoration(
                            labelText: 'Subcategoria',
                            border: OutlineInputBorder(),
                          ),
                          value: _subcategoria,
                          items:
                              (_categorias[_categoria] ?? []).map((sub) {
                                return DropdownMenuItem(
                                  value: sub,
                                  child: Text(sub),
                                );
                              }).toList(),
                          onChanged:
                              (value) => setState(() => _subcategoria = value),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _descricaoController,
                    decoration: const InputDecoration(
                      labelText: 'Descrição/Resumo',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    '📅 Datas e Estado',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Data do Documento'),
                          subtitle: Text(
                            _dataDocumento != null
                                ? '${_dataDocumento!.day}/${_dataDocumento!.month}/${_dataDocumento!.year}'
                                : 'Selecionar data',
                          ),
                          trailing: const Icon(Icons.calendar_today),
                          onTap: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: _dataDocumento ?? DateTime.now(),
                              firstDate: DateTime(1900),
                              lastDate: DateTime(2100),
                            );
                            if (picked != null) {
                              setState(() => _dataDocumento = picked);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _palavraChaveController,
                          decoration: const InputDecoration(
                            labelText: 'Palavras-chave',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _grupoController,
                          decoration: const InputDecoration(
                            labelText: 'Grupo/Comissão Responsável',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    '📤 Uploads e Autores',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _autorController,
                          decoration: const InputDecoration(
                            labelText: 'Autor/Responsável',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          decoration: const InputDecoration(
                            labelText: 'Permissões de Acesso',
                            border: OutlineInputBorder(),
                          ),
                          value: _permissoes,
                          items: const [
                            DropdownMenuItem(
                              value: 'todos',
                              child: Text('Visível para todos'),
                            ),
                            DropdownMenuItem(
                              value: 'comissao',
                              child: Text('Apenas membros da comissão'),
                            ),
                            DropdownMenuItem(
                              value: 'admin',
                              child: Text('Apenas administradores'),
                            ),
                          ],
                          onChanged:
                              (value) => setState(() => _permissoes = value),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _observacoesController,
                    decoration: const InputDecoration(
                      labelText: 'Observações',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 4,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _ficheiro != null
                        ? 'Tipo de Ficheiro: .${_ficheiro!.extension}'
                        : widget.documento.tipoFicheiro != null
                        ? 'Tipo de Ficheiro: .${widget.documento.tipoFicheiro}'
                        : 'Tipo de Ficheiro: -',
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _ficheiro != null
                              ? 'Ficheiro: ${_ficheiro!.name}'
                              : widget.documento.titulo ??
                                  'Nenhum ficheiro selecionado',
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: _pickFile,
                        child: const Text('Selecionar Novo Ficheiro'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: widget.onCancel,
                        child: const Text('Cancelar'),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.save),
                        label: const Text('Salvar Alterações'),
                        onPressed: _salvar,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (_isLoading)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}
