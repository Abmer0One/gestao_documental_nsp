import 'package:flutter/material.dart';

class PreciseImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    // Inicia no canto superior direito
    path.moveTo(size.width, 0);

    // Vai para o canto superior esquerdo
    path.lineTo(0, 0);

    // Curva inicial muito suave no lado esquerdo
    path.quadraticBezierTo(
      size.width * 0.12,
      size.height * 0.08,
      size.width * 0.18,
      size.height * 0.20,
    );

    // Primeira ondulação - entrada suave
    path.quadraticBezierTo(
      size.width * 0.24,
      size.height * 0.32,
      size.width * 0.16,
      size.height * 0.42,
    );

    // Ondulação central - ponto mais profundo
    path.quadraticBezierTo(
      size.width * 0.08,
      size.height * 0.52,
      size.width * 0.20,
      size.height * 0.62,
    );

    // Segunda ondulação - saída suave
    path.quadraticBezierTo(
      size.width * 0.32,
      size.height * 0.72,
      size.width * 0.18,
      size.height * 0.80,
    );

    // Curva final para o fundo
    path.quadraticBezierTo(
      size.width * 0.10,
      size.height * 0.88,
      size.width * 0.08,
      size.height * 0.94,
    );

    // Transição final suave para o canto inferior esquerdo
    path.quadraticBezierTo(
      size.width * 0.04,
      size.height * 0.97,
      0,
      size.height,
    );

    // Vai para o canto inferior direito
    path.lineTo(size.width, size.height);

    // Fecha o path voltando ao ponto inicial
    path.lineTo(size.width, 0);

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
