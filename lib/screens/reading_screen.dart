import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/reading_provider.dart';

class ReadingScreen extends StatefulWidget {
  const ReadingScreen({super.key});

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ReadingProvider>().loadReadingTests();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1931),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1931),
        foregroundColor: const Color(0xFFFFD700),
        title: const Text(
          'O\'qish qismini rivojlantirish',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF0A1931),
        ),
        child: Consumer<ReadingProvider>(
          builder: (context, readingProvider, child) {
            if (readingProvider.isLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF9C27B0),
                ),
              );
            }

            if (readingProvider.readingTests.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.menu_book_outlined,
                      size: 80,
                      color: Colors.white54,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Hozircha o\'qish testlari mavjud emas',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white70,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Tez orada qo\'shiladi',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white54,
                      ),
                    ),
                  ],
                ),
              );
            }

            return SafeArea(
              child: ListView.builder(
                padding: const EdgeInsets.all(20.0),
                itemCount: readingProvider.readingTests.length,
                itemBuilder: (context, index) {
                  final test = readingProvider.readingTests[index];
                  return _buildReadingTestCard(context, test, index);
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildReadingTestCard(BuildContext context, Map<String, dynamic> test, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: const Color(0xFF1A2332),
          border: Border.all(
            color: const Color(0xFF9C27B0),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A1931),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFF9C27B0), width: 1),
                  ),
                  child: const Icon(
                    Icons.menu_book,
                    color: Color(0xFF9C27B0),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        test['title'] ?? 'Matn Test ${index + 1}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF9C27B0),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        test['description'] ?? 'O\'qish mashqi',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            if (test['preview'] != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A1931),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF9C27B0).withOpacity(0.3), width: 1),
                ),
                child: Text(
                  test['preview'],
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                    height: 1.5,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 15),
            ],
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Matn testini boshlash
                      _startReadingTest(test);
                    },
                    icon: const Icon(Icons.visibility),
                    label: const Text('Matnni o\'qish'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF9C27B0),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A1931),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFF9C27B0), width: 1),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.article,
                        color: Color(0xFF9C27B0),
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        test['wordCount'] ?? '~500',
                        style: const TextStyle(
                          color: Color(0xFF9C27B0),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _startReadingTest(Map<String, dynamic> test) {
    // Hozircha placeholder
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Matn testi: ${test['title']} ochilmoqda...'),
        backgroundColor: const Color(0xFF9C27B0),
      ),
    );
  }
}