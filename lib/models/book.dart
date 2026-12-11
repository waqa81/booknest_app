import 'package:flutter/material.dart';

class Book {
  const Book({
    required this.title,
    required this.rating,
    required this.color,
  });

  final String title;
  final String rating;
  final Color color;

  static const List<Book> catalog = [
    Book(
      title: 'The Silent Forest',
      rating: '4.8',
      color: Color(0xFF164B4A),
    ),
    Book(
      title: 'Starless Journey',
      rating: '4.9',
      color: Color(0xFF343167),
    ),
    Book(
      title: 'After Dark',
      rating: '4.7',
      color: Color(0xFF123C56),
    ),
    Book(
      title: 'The Last Book',
      rating: '4.6',
      color: Color(0xFF5B4C74),
    ),
  ];
}
