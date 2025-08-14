import 'package:flutter/material.dart';

class BookDescription extends StatelessWidget {
  final String description;

  const BookDescription({Key? key, required this.description})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Descrição do Documento",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(description, style: const TextStyle(fontSize: 16, height: 1.5)),
      ],
    );
  }
}
