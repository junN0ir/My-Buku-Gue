import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/book.dart';

Future<void> toggleBookFavorite({
  required BuildContext context,
  required Book book,
  required VoidCallback onStateChanged,
}) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final isFav = book.isFavorite;

  book.isFavorite = !isFav;
  onStateChanged();

  try {
    if (!isFav) {
      await DatabaseHelper.instance.addFavorite(book.id!);
    } else {
      await DatabaseHelper.instance.removeFavorite(book.id!);
    }
  } catch (e) {
    book.isFavorite = isFav;
    onStateChanged();

    if (messenger != null && messenger.mounted) {
      final pesan = DatabaseHelper.getFriendlyErrorMessage(e);
      messenger.showSnackBar(
        SnackBar(
          content: Text(pesan),
          backgroundColor: const Color(0xFF424242),
        ),
      );
    }
  }
}
