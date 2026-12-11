import '../models/book.dart';

class BookController {
  List<Book> getBooks() {
    return Book.catalog;
  }
}
