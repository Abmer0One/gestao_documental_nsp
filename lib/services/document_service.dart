import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:crypto/crypto.dart';
import '../models/documento_model.dart';

class DocumentoService {
  final _firestore = FirebaseFirestore.instance;

  /// Credenciais da API do Cloudinary
  final String _apiKey = '345163359689154';
  final String _apiSecret = 'nW5rp6Wpj-z9u1MXj4b7Mbgl6w4';
  final String cloudName = 'dxr4vydp2';
  final String uploadPreset = 'docs_upload';
  final privateApiKey = 'private_B3nZeTjUl5NQ7G/QoNIaLZkGPhk=';

  // ✅ Upload via Flutter Web (com Uint8List) - MANTIDO
  Future<Map<String, String>> uploadToImageKit(
    Uint8List bytes,
    String filename,
  ) async {
    final uri = Uri.parse('https://upload.imagekit.io/api/v1/files/upload');

    final request =
        http.MultipartRequest('POST', uri)
          ..headers['Authorization'] =
              'Basic ${base64Encode(utf8.encode('$privateApiKey:'))}' // ← tua PUBLIC_KEY com ":" no final
          ..fields['fileName'] = filename
          ..fields['useUniqueFileName'] = 'true'
          ..fields['folder'] =
              '/Liturgia_docs' // opcional: pasta onde salvar no ImageKit
          ..files.add(
            http.MultipartFile.fromBytes('file', bytes, filename: filename),
          );

    final response = await request.send();
    final resBody = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final jsonResponse = json.decode(resBody);
      return {
        'secure_url': jsonResponse['url'], // ← URL de acesso ao ficheiro
        'file_id':
            jsonResponse['fileId'], // ← ID do ImageKit para possível exclusão
      };
    } else {
      throw Exception('Erro ao enviar para o ImageKit: $resBody');
    }
  }

  // ✅ MÉTODO CORRIGIDO: Gerar assinatura para API do Cloudinary
  String _generateSignature(Map<String, String> params) {
    // Ordenar parâmetros alfabeticamente
    final sortedParams = Map.fromEntries(
      params.entries.toList()..sort((a, b) => a.key.compareTo(b.key)),
    );

    // Criar string de parâmetros
    final paramString = sortedParams.entries
        .map((entry) => '${entry.key}=${entry.value}')
        .join('&');

    // Adicionar API secret
    final stringToSign = '$paramString$_apiSecret';

    // Gerar hash SHA1
    final bytes = utf8.encode(stringToSign);
    final digest = sha1.convert(bytes);

    return digest.toString();
  }

  // ✅ MÉTODO CORRIGIDO: Eliminar documento do Cloudinary
  Future<void> eliminarDocumentoImageKit(String fileId) async {
    final response = await http.delete(
      Uri.parse('https://api.imagekit.io/v1/files/$fileId'),
      headers: {
        'Authorization':
            'Basic ${base64Encode(utf8.encode('$privateApiKey:'))}',
      },
    );

    if (response.statusCode == 204) {
      print('Arquivo excluído com sucesso do ImageKit.');
    } else {
      throw Exception(
        'Erro ao excluir do ImageKit: ${response.statusCode} ${response.body}',
      );
    }
  }

  // ✅ MÉTODO REMOVIDO: excluirViaBackend (estava incorreto)
  // O método anterior estava a fazer chamada direta para a API do Cloudinary
  // sem autenticação adequada. Foi substituído pelo método corrigido acima.

  // ✅ MÉTODO MANTIDO: Eliminar documento do Firestore
  Future<void> eliminarDocumentoFirestore(String docId) async {
    try {
      await _firestore.collection('documentos').doc(docId).delete();
      print('Documento eliminado com sucesso do Firestore: $docId');
    } catch (e) {
      print('Erro ao eliminar do Firestore: $e');
      rethrow;
    }
  }

  // ✅ MÉTODOS MANTIDOS: Salvar e listar documentos
  Future<void> salvarDocumento(DocumentoModel doc) async {
    await _firestore.collection('documentos').add(doc.toMap());
  }

  final CollectionReference _collection = FirebaseFirestore.instance.collection(
    'documentos',
  );

  Future<List<DocumentoModel>> listarDocumentos() async {
    final snapshot = await _collection.get();
    return snapshot.docs
        .map(
          (doc) => DocumentoModel.fromMap(
            doc.data() as Map<String, dynamic>,
            doc.id,
          ),
        )
        .toList();
  }

  Future<List<DocumentoModel>> listarDocumentosPaginado({
    DocumentoModel? ultimoDocumento,
    int limite = 4,
  }) async {
    Query query = _collection.orderBy('data', descending: true).limit(limite);

    if (ultimoDocumento != null) {
      final ultimoSnapshot = await _collection.doc(ultimoDocumento.id).get();
      if (ultimoSnapshot.exists) {
        query = query.startAfterDocument(ultimoSnapshot);
      }
    }

    final snapshot = await query.get();

    return snapshot.docs
        .map(
          (doc) => DocumentoModel.fromMap(
            doc.data() as Map<String, dynamic>,
            doc.id,
          ),
        )
        .toList();
  }

  // ✅ MÉTODO ADICIONAL: Verificar se documento existe no Cloudinary
  Future<bool> verificarDocumentoCloudinary(String publicId) async {
    try {
      final timestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;

      final signature = _generateSignature({
        'public_id': publicId,
        'timestamp': timestamp.toString(),
      });

      final url = Uri.parse(
        'https://api.cloudinary.com/v1_1/$cloudName/resources/raw/$publicId',
      );

      final response = await http.get(
        url.replace(
          queryParameters: {
            'api_key': _apiKey,
            'timestamp': timestamp.toString(),
            'signature': signature,
          },
        ),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Erro ao verificar documento no Cloudinary: $e');
      return false;
    }
  }

  Future<void> atualizarDocumentoFirestore(DocumentoModel documento) async {
    await _firestore.collection('documentos').doc(documento.id).update({
      'titulo': documento.titulo,
      'categoria': documento.categoria,
      'subcategoria': documento.subcategoria,
      'descricao': documento.descricao,
      'data': documento.data?.toIso8601String(),
      'palavraChave': documento.palavraChave,
      'grupo': documento.grupo,
      'autor': documento.autor,
      'permissoes': documento.permissoes,
      'observacoes': documento.observacoes,
      'urlArquivo': documento.urlArquivo,
      'nomeArquivo': documento.nomeArquivo,
      'tipoFicheiro': documento.tipoFicheiro,
      'cloudinaryPublicId': documento.cloudinaryPublicId,
    });
  }
}
