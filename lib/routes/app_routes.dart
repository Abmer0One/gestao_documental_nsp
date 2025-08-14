import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/controllers/book_controller.dart';
import 'package:liturgia_gestao_web/repositories/book_repository.dart';
import 'package:liturgia_gestao_web/views/definicoes_view.dart';
import 'package:liturgia_gestao_web/views/documentos/book_page.dart';
import 'package:liturgia_gestao_web/views/documentos/registar_documento_view.dart';
import 'package:liturgia_gestao_web/views/documentos_views.dart';
import 'package:liturgia_gestao_web/views/utilizadores_view.dart';
import '../views/home_page.dart';

class AppRoutes {
  static const String home = '/';
  static const String documentos = '/documentos';
  static const String utilizadores = '/utilizadores';
  static const String definicoes = '/definicoes';
  static const String registarDocumento = '/registar-documento';
  static const String verDocumento = '/ver-documento';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case documentos:
        return MaterialPageRoute(builder: (_) => const DocumentosView());
      case utilizadores:
        return MaterialPageRoute(builder: (_) => const UtilizadoresView());
      case definicoes:
        return MaterialPageRoute(builder: (_) => const DefinicoesView());
      case registarDocumento:
        return MaterialPageRoute(builder: (_) => const RegistarDocumentoView());
      case verDocumento:
        return MaterialPageRoute(
          builder:
              (_) => BookPage(controller: BookController(MockBookRepository())),
        );
      default:
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(
                  child: Text('Página não encontrada: ${settings.name}'),
                ),
              ),
        );
    }
  }
}
