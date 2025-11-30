import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Book Card Animation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const BookLibraryScreen(),
    );
  }
}

class BookLibraryScreen extends StatefulWidget {
  const BookLibraryScreen({Key? key}) : super(key: key);

  @override
  State<BookLibraryScreen> createState() => _BookLibraryScreenState();
}

class _BookLibraryScreenState extends State<BookLibraryScreen> {
  int? expandedIndex;

  final List<BookData> books = [
    BookData(
      title: '1984',
      author: 'Джордж Оруэлл',
      year: 1949,
      pages: '340',
      genre: 'Антиутопия',
      description:
      'Мрачное будущее тотального контроля и наблюдения. История о свободе, страхе и силе мысли.',
      color: const Color(0xFF42A5F5),
      gradientEnd: const Color(0xFF1E88E5),
    ),
    BookData(
      title: 'Братья Карамазовы',
      author: 'Фёдор Достоевский',
      year: 1880,
      pages: '824',
      genre: 'Философский роман',
      description:
      'Роман о вере и неверии, свободе воли, ответственности и человеческих страстях.',
      color: const Color(0xFFAB47BC),
      gradientEnd: const Color(0xFF8E24AA),
    ),
    BookData(
      title: 'Над пропастью во ржи',
      author: 'Джером Д. Сэлинджер',
      year: 1951,
      pages: '277',
      genre: 'Роман о взрослении',
      description:
      'Исповедальный рассказ подростка, потерявшего опору и пытающегося понять своё место в мире.',
      color: const Color(0xFFFF7043),
      gradientEnd: const Color(0xFFF4511E),
    ),
    BookData(
      title: 'Три товарища',
      author: 'Эрих Мария Ремарк',
      year: 1936,
      pages: '480',
      genre: 'Драматический роман',
      description:
      'История дружбы, любви и надежды на фоне послевоенной Европы и личных кризисов героев.',
      color: const Color(0xFF26A69A),
      gradientEnd: const Color(0xFF00897B),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Text(
                      'Читалка',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Нажмите на карточку — она расширится и покажет краткое досье на книгу',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color.fromARGB(204, 255, 255, 255),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  itemCount: books.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: BookCard(
                        book: books[index],
                        isExpanded: expandedIndex == index,
                        onTap: () {
                          setState(() {
                            expandedIndex =
                            expandedIndex == index ? null : index;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BookData {
  final String title;
  final String author;
  final int year;
  final String pages;
  final String genre;
  final String description;
  final Color color;
  final Color gradientEnd;

  BookData({
    required this.title,
    required this.author,
    required this.year,
    required this.pages,
    required this.genre,
    required this.description,
    required this.color,
    required this.gradientEnd,
  });
}

Widget infoRow(String label, String value, {bool inverted = false}) {
  final baseColor = inverted ? Colors.white : const Color(0xFF555555);
  final valueColor = inverted ? Colors.white : const Color(0xFF222222);

  return Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: baseColor.withOpacity(0.8),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: valueColor,
          ),
        ),
      ],
    ),
  );
}

class BookCard extends StatelessWidget {
  final BookData book;
  final bool isExpanded;
  final VoidCallback onTap;

  const BookCard({
    Key? key,
    required this.book,
    required this.isExpanded,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final backgroundGradient = isExpanded
        ? LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [book.color, book.gradientEnd],
    )
        : const LinearGradient(
      colors: [Colors.white, Colors.white],
    );

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          gradient: backgroundGradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
          border: Border(
            left: BorderSide(
              color: book.color,
              width: 4,
            ),
          ),
        ),
        transform: Matrix4.identity()..scale(isExpanded ? 1.08 : 1.0),
        transformAlignment: Alignment.center,
        padding: EdgeInsets.all(isExpanded ? 28 : 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            //Заголовок книги
            Text(
              book.title,
              style: TextStyle(
                fontSize: isExpanded ? 22 : 18,
                fontWeight: FontWeight.bold,
                color: isExpanded ? Colors.white : const Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 4),

            //Подзаголовок: автор + год
            Text(
              '${book.author}, ${book.year}',
              style: TextStyle(
                fontSize: 13,
                color: isExpanded
                    ? Colors.white.withOpacity(0.85)
                    : const Color(0xFF777777),
              ),
            ),

            if (isExpanded) ...[
              const SizedBox(height: 14),
              AnimatedOpacity(
                opacity: isExpanded ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 400),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //Описание
                    Text(
                      book.description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.95),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 14),

                    //Разделитель
                    Container(
                      height: 1,
                      margin: const EdgeInsets.only(bottom: 10),
                      color: Colors.white.withOpacity(0.25),
                    ),

                    //Информация о книге
                    infoRow('Страниц', book.pages, inverted: true),
                    infoRow('Жанр', book.genre, inverted: true),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
