import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/views/home_page.dart';

class AuthController {
  // Método de login existente
  Future<void> loginUser({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    try {
      // Implementar lógica de login aqui
      // Por exemplo: chamada para API, validação, etc.

      if (email.isEmpty || password.isEmpty) {
        _showErrorDialog(context, 'Por favor, preencha todos os campos.');
        return;
      }

      // Simular chamada de API
      await Future.delayed(const Duration(seconds: 1));
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );

      // Navegar para a próxima tela em caso de sucesso
      // Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      _showErrorDialog(context, 'Erro ao fazer login: ${e.toString()}');
    }
  }

  // Novo método de registro
  Future<void> registerUser({
    required BuildContext context,
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    try {
      // Validações básicas
      if (firstName.isEmpty ||
          lastName.isEmpty ||
          email.isEmpty ||
          password.isEmpty) {
        _showErrorDialog(context, 'Por favor, preencha todos os campos.');
        return;
      }

      if (!_isValidEmail(email)) {
        _showErrorDialog(context, 'Por favor, insira um email válido.');
        return;
      }

      if (password.length < 6) {
        _showErrorDialog(context, 'A senha deve ter pelo menos 6 caracteres.');
        return;
      }

      // Simular chamada de API para registro
      await Future.delayed(const Duration(seconds: 2));

      // Mostrar sucesso
      _showSuccessDialog(context, 'Conta criada com sucesso!');

      // Navegar de volta para login ou para home
      // Navigator.pushReplacementNamed(context, '/login');
    } catch (e) {
      _showErrorDialog(context, 'Erro ao criar conta: ${e.toString()}');
    }
  }

  // Método auxiliar para validar email
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  // Método auxiliar para mostrar erro
  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Erro'),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
    );
  }

  // Método auxiliar para mostrar sucesso
  void _showSuccessDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Sucesso'),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
    );
  }
}
