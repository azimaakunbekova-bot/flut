import 'package:flutter/material.dart';
import 'constants.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lavender Library',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: bgColor,
        colorScheme: ColorScheme.fromSeed(seedColor: mainColor),
        appBarTheme: const AppBarTheme(
          backgroundColor: bgColor,
          foregroundColor: textColor,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const CatalogPage(),
    );
  }
}

// ЭКРАН КАТАЛОГА

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Lavender Library ♡',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            child: Text(
              'Твоя уютная книжная коллекция',
              style: TextStyle(color: mainColor, fontSize: 16),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: books.length,

              itemBuilder: (context, index) {
                final book = books[index];

                return Card(
                  color: cardColor,
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),

                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        book.assetPath,
                        width: 65,
                        height: 95,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) {
                          return Container(
                            width: 65,
                            height: 95,
                            color: lilacColor,
                            child: const Icon(
                              Icons.menu_book,
                              color: mainColor,
                              size: 30,
                            ),
                          );
                        },
                      ),
                    ),

                    title: Text(
                      book.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: textColor,
                        fontSize: 15,
                      ),
                    ),

                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(
                        book.author,
                        style: const TextStyle(color: mainColor, fontSize: 13),
                      ),
                    ),

                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      color: mainColor,
                      size: 16,
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(book: book),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ДЕТАЛЬНЫЙ ЭКРАН КНИГИ

class DetailPage extends StatefulWidget {
  final Book book;

  const DetailPage({super.key, required this.book});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('О книге')),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                widget.book.assetPath,
                height: 260,
                width: 180,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) {
                  return Container(
                    height: 260,
                    width: 180,
                    color: lilacColor,
                    child: const Icon(
                      Icons.menu_book,
                      size: 70,
                      color: mainColor,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 25),

            Text(
              widget.book.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              widget.book.author,
              style: const TextStyle(fontSize: 16, color: mainColor),
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Аннотация',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    widget.book.annotation,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.6,
                      color: Color(0xFF786787),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 52,

              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    isFavorite = !isFavorite;
                  });
                },

                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),

                label: Text(
                  isFavorite ? 'Добавлено в избранное' : 'Добавить в избранное',
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: isFavorite
                      ? const Color(0xFFB9D8B4)
                      : lilacColor,

                  foregroundColor: textColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                '← Назад в каталог',
                style: TextStyle(color: mainColor, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
