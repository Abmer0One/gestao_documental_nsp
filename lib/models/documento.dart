enum TipoDocumento { recibo, contrato, outro }

class Documento {
  final String nome;
  final String extensao;
  final String autor;
  final String localizacao;
  final double valor;
  final TipoDocumento tipo;
  final int tamanhoMB;

  Documento({
    required this.nome,
    required this.extensao,
    required this.autor,
    required this.localizacao,
    required this.valor,
    required this.tipo,
    required this.tamanhoMB,
  });
}
