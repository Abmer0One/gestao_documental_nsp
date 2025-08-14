import 'package:liturgia_gestao_web/models/book_model.dart';

abstract class BookRepository {
  Future<Book> fetchBookData();
}

class MockBookRepository implements BookRepository {
  @override
  Future<Book> fetchBookData() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    return Book(
      title: "The Namesake",
      author: "JOURNALA MEN",
      description:
          "Journey is about a transparent of Muslim's established state young empire as an elite "
          "and brilliant in the prosperous. But more than one of the very few fields worshi- "
          "ent with its absolute definitions - it turns out that Muslims are just human, "
          "and not as young for them and human narratives come from the Torah. This is "
          "of the true world, the 1950s newspaper journal, and the highest symbol given for "
          "the time, society, and composition in Zhejiang have conquered these states to",
      rating: 4.2,
      reviewCount: 1284,
      coverUrl: "https://example.com/namesake_cover.jpg",
      publishedDate: "1950s",
    );
  }
}
