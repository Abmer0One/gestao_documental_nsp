import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/controllers/book_controller.dart';
import 'package:liturgia_gestao_web/views/documentos/widgets/book_info.dart';
import 'widgets/book_cover.dart';
import 'widgets/book_description.dart';
import 'widgets/rating_section.dart';

class BookPage extends StatelessWidget {
  final BookController controller;

  const BookPage({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: controller.loadBookData(),
      builder: (context, snapshot) {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.error != null) {
          return Center(child: Text(controller.error!));
        }

        if (controller.book == null) {
          return const Center(child: Text('No book data available'));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BookCover(coverUrl: controller.book!.coverUrl),
                  const SizedBox(width: 20),
                  Expanded(
                    child: BookInfoSection(
                      title: controller.book!.title,
                      author: controller.book!.author,
                      publishedDate: controller.book!.publishedDate,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              RatingSection(
                rating: controller.book!.rating,
                reviewCount: controller.book!.reviewCount,
              ),
              const SizedBox(height: 20),
              BookDescription(description: controller.book!.description),
            ],
          ),
        );
      },
    );
  }
}
