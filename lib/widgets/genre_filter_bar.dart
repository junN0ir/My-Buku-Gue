import 'package:flutter/material.dart';

class GenreFilterBar extends StatelessWidget {
  final Iterable<String> genres;
  final String selectedGenre;
  final ValueChanged<String> onSelected;

  const GenreFilterBar({
    super.key,
    required this.genres,
    required this.selectedGenre,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Row(
      children: [
        const Text(
          'Filter genre',
          style: TextStyle(fontSize: 13, color: Colors.black87),
        ),
        const Spacer(),
        PopupMenuButton<String>(
          initialValue: selectedGenre,
          onSelected: onSelected,
          itemBuilder: (context) => genres
              .map((genre) => PopupMenuItem(value: genre, child: Text(genre)))
              .toList(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: primary.withValues(alpha: 0.4)),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  selectedGenre,
                  style: TextStyle(
                    color: primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.keyboard_arrow_down, color: primary, size: 18),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
