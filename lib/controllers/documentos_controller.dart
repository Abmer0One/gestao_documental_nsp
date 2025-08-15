import 'dart:io' as io;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/services/document_service.dart';
import '../models/documento_model.dart';

class DocumentosController extends ChangeNotifier {
  List<DocumentoModel> _documentos = [];
  List<DocumentoModel> get documentos => _documentos;
  final DocumentoService _documentoService = DocumentoService();

  bool _carregando = false;
  bool temMais = true;
  DocumentoModel? _ultimoDocumento;
  final int itensPorPagina = 4;

  final List<DocumentoModel> _historicoUltimosDocs = [];
  int paginaAtual = 0;

  bool get temPaginaAnterior => paginaAtual > 0;
  bool get temProximaPagina => temMais;

  List<DocumentoModel> _todosDocumentos = [];

  String _termoBusca = '';
  String? _categoria;
  String? _periodo;
  String? _tipo;

  DateTime? _dataInicio;
  DateTime? _dataFim;

  DateTime? get dataInicio => _dataInicio;
  DateTime? get dataFim => _dataFim;
  DateTimeRange? get dateRange =>
      (_dataInicio != null && _dataFim != null)
          ? DateTimeRange(start: _dataInicio!, end: _dataFim!)
          : null;

  final DocumentoService service = DocumentoService();
  DocumentoModel? ultimoDocumento;

  Future<void> carregarPagina({int limite = 10}) async {
    try {
      final novos = await service.listarDocumentosPaginado(
        ultimoDocumento: ultimoDocumento,
        limite: limite,
      );

      if (novos.isEmpty) {
        temMais = false;
      } else {
        _documentos.addAll(novos);
        _todosDocumentos.addAll(
          novos,
        ); // 🔹 Agora os filtros terão base para funcionar
        ultimoDocumento = novos.last;
      }

      notifyListeners();
    } catch (e) {
      debugPrint('Erro carregarPagina: $e');
    }
  }

  Future<void> resetPagination() async {
    _documentos.clear();
    _todosDocumentos.clear(); // 🔹 Limpa base de filtros
    temMais = true;
    ultimoDocumento = null;
    notifyListeners();
  }

  void onSearchChanged(String value) {
    _termoBusca = value.toLowerCase();
    filtrarDocumentos();
  }

  void onCategoriaChanged(String categoria) {
    _categoria = categoria;
    filtrarDocumentos();
  }

  void onPeriodoChanged(String periodo) {
    _periodo = periodo;
    filtrarDocumentos();
  }

  void onTipoChanged(String tipo) {
    _tipo = tipo;
    filtrarDocumentos();
  }

  void onDataInicioChanged(DateTime? data) {
    _dataInicio = data;
    filtrarDocumentos();
  }

  void onDataFimChanged(DateTime? data) {
    _dataFim = data;
    filtrarDocumentos();
  }

  void onDateRangeChanged(DateTimeRange? range) {
    if (range == null) {
      _dataInicio = null;
      _dataFim = null;
    } else {
      // normalizar horas se necessário
      _dataInicio = DateTime(
        range.start.year,
        range.start.month,
        range.start.day,
      );
      _dataFim = DateTime(
        range.end.year,
        range.end.month,
        range.end.day,
        23,
        59,
        59,
      );
    }
    filtrarDocumentos();
  }

  bool _validarPeriodo(DocumentoModel doc) {
    // se não há data no documento deixamos passar (ou podes trocar para false se preferires)
    if (doc.data == null) return true;

    final data = doc.data!;

    // 1) Se existe intervalos selecionados pelo utilizador, dão prioridade
    if (_dataInicio != null || _dataFim != null) {
      if (_dataInicio != null && data.isBefore(_dataInicio!)) return false;
      if (_dataFim != null && data.isAfter(_dataFim!)) return false;
      return true;
    }

    // 2) Se existe um periodo pré-definido (dropdown) trata-se aqui.
    if (_periodo == null) return true;

    final agora = DateTime.now();

    switch (_periodo) {
      case 'hoje':
      case 'Hoje':
        return data.year == agora.year &&
            data.month == agora.month &&
            data.day == agora.day;

      case 'esta_semana':
      case 'Esta semana':
        final primeira = agora.subtract(Duration(days: agora.weekday - 1));
        final ultima = primeira.add(const Duration(days: 6));
        return !data.isBefore(primeira) && !data.isAfter(ultima);

      case 'este_mes':
      case 'Este mês':
        return data.year == agora.year && data.month == agora.month;

      case 'ultimos_3_meses':
        final limite = agora.subtract(const Duration(days: 90)); // aproximação
        return !data.isBefore(limite);

      case 'este_ano':
      case 'Este ano':
        return data.year == agora.year;

      default:
        return true;
    }
  }

  void filtrarDocumentos() {
    _documentos =
        _todosDocumentos.where((doc) {
          final titulo = doc.titulo.toLowerCase();
          final autor = (doc.autor ?? '').toLowerCase();
          final termoOK =
              _termoBusca.isEmpty ||
              titulo.contains(_termoBusca) ||
              autor.contains(_termoBusca);
          final categoriaOK = _categoria == null || doc.categoria == _categoria;
          final tipoOK = _tipo == null || doc.tipoFicheiro == _tipo;
          final periodoOK = _validarPeriodo(doc);

          return termoOK && categoriaOK && tipoOK && periodoOK;
        }).toList();

    notifyListeners();
  }

  void limparFiltros() {
    _termoBusca = '';
    _categoria = null;
    _periodo = null;
    _tipo = null;
    _dataInicio = null;
    _dataFim = null;
    _documentos = List.from(_todosDocumentos); // 🔹 Volta a mostrar tudo
    notifyListeners();
  }

  Future<void> carregarPrimeiraPagina() async {
    _documentos.clear();
    temMais = true;
    _ultimoDocumento = null;
    _historicoUltimosDocs.clear();
    paginaAtual = 0;
    await carregarPagina();
  }

  Future<void> irParaProximaPagina() async {
    if (!temMais || _carregando) return;
    _historicoUltimosDocs.add(_ultimoDocumento!);
    paginaAtual++;
    await carregarPagina();
  }

  Future<void> irParaPaginaAnterior() async {
    if (!temPaginaAnterior || _carregando) return;
    paginaAtual--;
    _ultimoDocumento =
        paginaAtual == 0 ? null : _historicoUltimosDocs[paginaAtual - 1];
    temMais = true;
    await carregarPagina();
  }

  // SIMULAÇÃO LOCAL (ainda usada por registrarDocumento, opcional para remover)
  Future<List<DocumentoModel>> buscarDocumentosDaBase() async {
    await Future.delayed(Duration(milliseconds: 500));
    return List.generate(
      53,
      (i) => DocumentoModel(
        id: '$i',
        titulo: 'Documento $i',
        categoria: 'Categoria ${(i % 5) + 1}',
        autor: 'Autor ${(i % 3) + 1}',
        data: DateTime.now().subtract(Duration(days: i)),
        tipoFicheiro: 'pdf',
      ),
    );
  }

  Future<void> registrarDocumento({
    required String titulo,
    String? categoria,
    String? subcategoria,
    String? descricao,
    DateTime? data,
    String? palavraChave,
    String? grupo,
    String? autor,
    String? permissoes,
    String? observacoes,
    PlatformFile? ficheiro,
  }) async {
    String? url;
    String? nome;
    String? tipo;
    String? cloudinaryPublicId;

    if (ficheiro != null) {
      nome = ficheiro.name;
      tipo = ficheiro.extension;

      if (kIsWeb) {
        final bytes = ficheiro.bytes;
        if (bytes != null) {
          final response = await _documentoService.uploadToImageKit(
            bytes,
            nome,
          );
          url = response['secure_url'];
          cloudinaryPublicId = response['file_id'];
        }
      } else {
        final path = ficheiro.path;
        if (path != null) {
          final file = io.File(path);
          final fileBytes = await file.readAsBytes();
          final response = await _documentoService.uploadToImageKit(
            fileBytes,
            nome,
          );
          url = response['secure_url'];
          cloudinaryPublicId = response['file_id'];
        }
      }
    }

    final doc = DocumentoModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      titulo: titulo,
      categoria: categoria,
      subcategoria: subcategoria,
      descricao: descricao,
      data: data,
      palavraChave: palavraChave,
      grupo: grupo,
      autor: autor,
      permissoes: permissoes,
      observacoes: observacoes,
      urlArquivo: url,
      nomeArquivo: nome,
      tipoFicheiro: tipo,
      cloudinaryPublicId: cloudinaryPublicId,
    );

    await _documentoService.salvarDocumento(doc);
  }

  Future<void> atualizarDocumento({
    required DocumentoModel original, // ⬅️ passe o doc antigo
    required String id,
    required String titulo,
    String? categoria,
    String? subcategoria,
    String? descricao,
    DateTime? data,
    String? palavraChave,
    String? grupo,
    String? autor,
    String? permissoes,
    String? observacoes,
    PlatformFile? ficheiro,
  }) async {
    // Começa com os valores atuais (para não sobrescrever com null)
    String? url = original.urlArquivo;
    String? nome = original.nomeArquivo;
    String? tipo = original.tipoFicheiro;
    String? cloudinaryPublicId = original.cloudinaryPublicId;

    // Se for selecionado um novo ficheiro, faz upload e SUBSTITUI os campos
    if (ficheiro != null) {
      nome = ficheiro.name;
      tipo = ficheiro.extension;

      if (kIsWeb) {
        final bytes = ficheiro.bytes;
        if (bytes != null) {
          final response = await _documentoService.uploadToImageKit(
            bytes,
            nome,
          );
          url = response['secure_url'];
          cloudinaryPublicId = response['file_id'];
        }
      } else {
        final path = ficheiro.path;
        if (path != null) {
          final file = io.File(path);
          final fileBytes = await file.readAsBytes();
          final response = await _documentoService.uploadToImageKit(
            fileBytes,
            nome,
          );
          url = response['secure_url'];
          cloudinaryPublicId = response['file_id'];
        }
      }
    }

    final docAtualizado = DocumentoModel(
      id: id,
      titulo: titulo,
      categoria: categoria,
      subcategoria: subcategoria,
      descricao: descricao,
      data: data,
      palavraChave: palavraChave,
      grupo: grupo,
      autor: autor,
      permissoes: permissoes,
      observacoes: observacoes,
      urlArquivo: url, // mantém antigo se não houve upload
      nomeArquivo: nome, // idem
      tipoFicheiro: tipo, // idem
      cloudinaryPublicId: cloudinaryPublicId, // idem
    );

    await _documentoService.atualizarDocumentoFirestore(docAtualizado);
    await resetPagination();
    await carregarPagina();
  }
}
