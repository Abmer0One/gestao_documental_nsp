import '../models/book_model.dart';
import '../repositories/book_repository.dart';

class BookController {
  final BookRepository _repository;
  Book? _book;
  bool _isLoading = false;
  String? _error;

  BookController(this._repository);

  Book? get book => _book;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadBookData() async {
    _isLoading = true;
    _error = null;

    try {
      _book = await _repository.fetchBookData();
    } catch (e) {
      _error = "Failed to load book data";
    } finally {
      _isLoading = false;
    }
  }
}
