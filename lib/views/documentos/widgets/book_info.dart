import 'package:flutter/material.dart';

class BookInfoSection extends StatelessWidget {
  final String title;
  final String author;
  final String publishedDate;

  const BookInfoSection({
    Key? key,
    required this.title,
    required this.author,
    required this.publishedDate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          "Publicado por: $author",
          style: TextStyle(fontSize: 18, color: Colors.grey[700]),
        ),
        const SizedBox(height: 8),
        Text(
          publishedDate,
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
      ],
    );
  }
}
