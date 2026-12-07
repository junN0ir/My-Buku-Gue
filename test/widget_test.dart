import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mybookgwehj/models/book.dart';
import 'package:mybookgwehj/utils/email_validator.dart';
import 'package:mybookgwehj/widgets/auth_text_field.dart';
import 'package:mybookgwehj/widgets/book_card.dart';
import 'package:mybookgwehj/widgets/book_search_bar.dart';
import 'package:mybookgwehj/widgets/genre_filter_bar.dart';
import 'package:mybookgwehj/widgets/primary_button.dart';

void main() {
  group('Book Model Tests', () {
    test('Book initialization and property assignment', () {
      final book = Book(
        id: 1,
        title: 'Buku Uji Coba',
        author: 'Penulis Hebat',
        category: 'Fiksi',
        rating: 4.8,
        pages: 350,
        cover: 'https://example.com/cover.jpg',
        publisher: 'Penerbit Utama',
        year: 2024,
        synopsis: 'Sinopsis buku uji coba.',
        authorBio: 'Biografi penulis uji coba.',
        isFavorite: true,
      );

      expect(book.id, 1);
      expect(book.title, 'Buku Uji Coba');
      expect(book.author, 'Penulis Hebat');
      expect(book.category, 'Fiksi');
      expect(book.rating, 4.8);
      expect(book.pages, 350);
      expect(book.isFavorite, true);
    });

    test('Book.fromMap parses Supabase response correctly', () {
      final map = {
        'id_buku': 10,
        'judul_buku': 'Harry Potter and the Sorcerer Stone',
        'penerbit': 'Scholastic',
        'sinopsis': 'Cerita penyihir cilik.',
        'tahun_terbit': 1997,
        'pages': 309,
        'cover': 'https://covers.openlibrary.org/b/isbn/9780590353427-L.jpg',
        'rating': 4.9,
        'is_favorite': true,
        'genre': {'nama_genre': 'Fantasy'},
        'penulis': {
          'nama_penulis': 'J.K. Rowling',
          'biografi': 'Penulis asal Inggris.'
        },
      };

      final book = Book.fromMap(map);
      expect(book.id, 10);
      expect(book.title, 'Harry Potter and the Sorcerer Stone');
      expect(book.category, 'Fantasy');
      expect(book.author, 'J.K. Rowling');
      expect(book.isFavorite, true);
    });

    test('Book.resolveCover handles local assets', () {
      final resolved = Book.resolveCover('Atomic Habits', 'http://fake.url');
      expect(resolved, 'assets/images/atomichabits.jpg');
    });
  });

  group('Easter Egg Normalization Test', () {
    test('Search easter egg query matches regardless of casing and spaces', () {
      const inputs = [
        'Islam ala Prabowo',
        'islam ala prabowo',
        'ISLAM ALA PRABOWO',
        'Islam  ala   Prabowo',
        '"Islam ala Prabowo"',
      ];

      for (final input in inputs) {
        final q = input.toLowerCase().trim();
        final normalizedQ = q
            .replaceAll(RegExp(r'\s+'), ' ')
            .replaceAll(RegExp(r'[".]'), '');
        expect(normalizedQ, 'islam ala prabowo');
      }
    });
  });

  group('Email Validator Tests', () {
    test('isValidEmail accepts valid email addresses and rejects invalid ones',
        () {
      expect(isValidEmail('testing123@email.com'), isTrue);
      expect(isValidEmail('user.name+tag@domain.co.id'), isTrue);
      expect(isValidEmail('invalid-email'), isFalse);
      expect(isValidEmail('user@domain'), isFalse);
      expect(isValidEmail(''), isFalse);
    });
  });

  group('Reusable Widget Tests', () {
    testWidgets('BookCard renders book details and triggers callbacks',
        (tester) async {
      var tapped = false;
      var favTapped = false;
      final book = Book(
        id: 5,
        title: 'Laskar Pelangi',
        author: 'Andrea Hirata',
        category: 'Fiction',
        rating: 4.8,
        pages: 529,
        cover: '',
        publisher: 'Bentang Pustaka',
        year: 2005,
        synopsis: 'Sinopsis.',
        authorBio: 'Bio.',
        isFavorite: false,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BookCard(
              book: book,
              onTap: () => tapped = true,
              onFavoriteTap: () => favTapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Laskar Pelangi'), findsOneWidget);
      expect(find.text('Andrea Hirata'), findsOneWidget);
      expect(find.text('Fiction'), findsOneWidget);
      expect(find.text('529 halaman'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.star_border));
      expect(favTapped, isTrue);

      await tester.tap(find.text('Laskar Pelangi'));
      expect(tapped, isTrue);
    });

    testWidgets('AuthTextField and PrimaryButton handle loading and input',
        (tester) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      var pressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                AuthTextField(
                  controller: controller,
                  icon: Icons.mail_outline,
                  hint: 'Masukkan email',
                ),
                PrimaryButton(
                  text: 'Masuk',
                  isLoading: false,
                  onPressed: () => pressed = true,
                ),
              ],
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), 'halo@email.com');
      expect(controller.text, 'halo@email.com');

      await tester.tap(find.text('Masuk'));
      expect(pressed, isTrue);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              text: 'Masuk',
              isLoading: true,
              onPressed: () {},
            ),
          ),
        ),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Masuk'), findsNothing);
    });

    testWidgets('BookSearchBar and GenreFilterBar work properly',
        (tester) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      String selectedGenre = 'Semua Genre';

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                BookSearchBar(controller: controller),
                GenreFilterBar(
                  genres: const ['Semua Genre', 'Fiction', 'Sci-Fi'],
                  selectedGenre: selectedGenre,
                  onSelected: (g) => selectedGenre = g,
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Cari Judul, Penulis, Genre'), findsOneWidget);
      expect(find.text('Semua Genre'), findsOneWidget);

      await tester.tap(find.text('Semua Genre'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sci-Fi').last);
      await tester.pumpAndSettle();

      expect(selectedGenre, 'Sci-Fi');
    });
  });
}
