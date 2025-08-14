class DocumentoModel {
  final String id;
  final String titulo;
  final String? categoria;
  final String? subcategoria;
  final String? descricao;
  final DateTime? data;
  final String? palavraChave;
  final String? grupo;
  final String? autor;
  final String? permissoes;
  final String? observacoes;
  final String? urlArquivo;
  final String? nomeArquivo;
  final String? tipoFicheiro;
  final String? cloudinaryPublicId;

  DocumentoModel({
    required this.id,
    required this.titulo,
    this.categoria,
    this.subcategoria,
    this.descricao,
    this.data,
    this.palavraChave,
    this.grupo,
    this.autor,
    this.permissoes,
    this.observacoes,
    this.urlArquivo,
    this.nomeArquivo,
    this.tipoFicheiro,
    this.cloudinaryPublicId,
  });

  factory DocumentoModel.fromMap(Map<String, dynamic> map, String documentId) {
    return DocumentoModel(
      id: documentId,
      titulo: map['titulo'] ?? '',
      categoria: map['categoria'],
      subcategoria: map['subcategoria'],
      descricao: map['descricao'],
      data: map['data'] != null ? DateTime.parse(map['data']) : null,
      palavraChave: map['palavraChave'],
      grupo: map['grupo'],
      autor: map['autor'],
      permissoes: map['permissoes'],
      observacoes: map['observacoes'],
      urlArquivo: map['urlArquivo'],
      nomeArquivo: map['nomeArquivo'],
      tipoFicheiro: map['tipoFicheiro'],
      cloudinaryPublicId: map['cloudinaryPublicId'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'categoria': categoria,
      'subcategoria': subcategoria,
      'descricao': descricao,
      'data': data?.toIso8601String(),
      'palavraChave': palavraChave,
      'grupo': grupo,
      'autor': autor,
      'permissoes': permissoes,
      'observacoes': observacoes,
      'urlArquivo': urlArquivo,
      'nomeArquivo': nomeArquivo,
      'tipoFicheiro': tipoFicheiro,
      'cloudinaryPublicId': cloudinaryPublicId,
    };
  }
}
