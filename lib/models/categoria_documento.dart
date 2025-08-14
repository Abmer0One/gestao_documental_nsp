enum CategoriaDocumento {
  boletinsInformativos,
  actasReunioes,
  lecionarios,
  manuaisFormacao,
  melodiasSalmos,
  canticosLiturgicos,
  estruturaLiturgica,
  outros,
}

extension CategoriaDocumentoExtension on CategoriaDocumento {
  String get label {
    switch (this) {
      case CategoriaDocumento.boletinsInformativos:
        return 'Boletins Informativos';
      case CategoriaDocumento.actasReunioes:
        return 'Actas de Reuniões';
      case CategoriaDocumento.lecionarios:
        return 'Lecionários';
      case CategoriaDocumento.manuaisFormacao:
        return 'Manuais de Formação';
      case CategoriaDocumento.melodiasSalmos:
        return 'Melodias dos Salmos';
      case CategoriaDocumento.canticosLiturgicos:
        return 'Cânticos Litúrgicos';
      case CategoriaDocumento.estruturaLiturgica:
        return 'Estrutura Litúrgica';
      case CategoriaDocumento.outros:
        return 'Outros Documentos';
    }
  }
}
