import 'package:flutter/material.dart';
import '../models/book.dart';
import '../utils/favorite_helper.dart';
import '../widgets/book_card.dart';
import '../widgets/book_search_bar.dart';
import '../widgets/genre_filter_bar.dart';
import 'book_detail_page.dart';

class FavoritePage extends StatefulWidget {
  final List<Book> favoriteBooks;
  final VoidCallback onChanged;
  final VoidCallback onFindBooks;

  const FavoritePage({
    super.key,
    required this.favoriteBooks,
    required this.onChanged,
    required this.onFindBooks,
  });

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  late TextEditingController _searchController;
  String _selectedGenre = 'Semua Genre';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openDetail(Book book) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BookDetailPage(book: book)),
    ).then((_) {
      setState(() {});
      widget.onChanged();
    });
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    if (widget.favoriteBooks.isEmpty) {
      return SafeArea(child: _buildEmptyState(primary));
    }

    final genres = <String>{'Semua Genre'};
    for (final book in widget.favoriteBooks) {
      genres.add(book.category);
    }

    final activeGenre =
        genres.contains(_selectedGenre) ? _selectedGenre : 'Semua Genre';

    final q = _searchController.text.toLowerCase().trim();
    final filtered = widget.favoriteBooks.where((book) {
      final matchSearch = q.isEmpty ||
          book.title.toLowerCase().contains(q) ||
          book.author.toLowerCase().contains(q) ||
          book.category.toLowerCase().contains(q);
      final matchGenre =
          activeGenre == 'Semua Genre' || book.category == activeGenre;
      return matchSearch && matchGenre;
    }).toList();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            BookSearchBar(
              controller: _searchController,
              onClear: () => _searchController.clear(),
            ),
            const SizedBox(height: 16),
            GenreFilterBar(
              genres: genres,
              selectedGenre: activeGenre,
              onSelected: (value) => setState(() => _selectedGenre = value),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Buku Favoritmu',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text('${filtered.length} buku',
                    style: TextStyle(
                        color: Colors.grey.shade600, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Text('Tidak ada buku yang cocok.',
                          style: TextStyle(color: Colors.grey.shade600)),
                    )
                  : ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final book = filtered[index];
                        return BookCard(
                          book: book,
                          onTap: () => _openDetail(book),
                          onFavoriteTap: () => toggleBookFavorite(
                            context: context,
                            book: book,
                            onStateChanged: () {
                              if (mounted) setState(() {});
                              widget.onChanged();
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Text(
      'Koleksi Favorit',
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildEmptyState(Color primary) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Koleksi Favorit',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                        color: primary.withValues(alpha: 0.08),
                        shape: BoxShape.circle),
                    child:
                        Icon(Icons.bookmark_border, color: primary, size: 44),
                  ),
                  const SizedBox(height: 20),
                  const Text('Belum ada buku favorit',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      'Buku favoritmu menunggu ditemukan. Jelajahi buku dan ketuk bintang untuk menyimpannya di sini.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                          height: 1.5),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: widget.onFindBooks,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Temukan Buku  →',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star_border,
                          size: 14, color: Colors.grey.shade500),
                      const SizedBox(width: 4),
                      Text('Satu ketukan untuk menyimpan buku.',
                          style: TextStyle(
                              color: Colors.grey.shade500, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
