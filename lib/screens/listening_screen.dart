import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/audio_provider.dart';

class ListeningScreen extends StatefulWidget {
  const ListeningScreen({super.key});

  @override
  State<ListeningScreen> createState() => _ListeningScreenState();
}

class _ListeningScreenState extends State<ListeningScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AudioProvider>().loadAudioTests();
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
          'Tinglash qismini rivojlantirish',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF0A1931),
        ),
        child: Consumer<AudioProvider>(
          builder: (context, audioProvider, child) {
            if (audioProvider.isLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF2196F3),
                ),
              );
            }

            if (audioProvider.audioTests.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.headphones_outlined,
                      size: 80,
                      color: Colors.white54,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Hozircha audio testlar mavjud emas',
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
                itemCount: audioProvider.audioTests.length,
                itemBuilder: (context, index) {
                  final test = audioProvider.audioTests[index];
                  return _buildAudioTestCard(context, test, index);
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAudioTestCard(BuildContext context, Map<String, dynamic> test, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: const Color(0xFF1A2332),
          border: Border.all(
            color: const Color(0xFF2196F3),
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
                    border: Border.all(color: const Color(0xFF2196F3), width: 1),
                  ),
                  child: const Icon(
                    Icons.headphones,
                    color: Color(0xFF2196F3),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        test['title'] ?? 'Audio Test ${index + 1}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2196F3),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        test['description'] ?? 'Tinglash mashqi',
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
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Audio testni boshlash
                      _startAudioTest(test);
                    },
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Testni boshlash'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2196F3),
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
                    border: Border.all(color: const Color(0xFF2196F3), width: 1),
                  ),
                  child: Text(
                    test['duration'] ?? '10 min',
                    style: const TextStyle(
                      color: Color(0xFF2196F3),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _startAudioTest(Map<String, dynamic> test) {
    // Hozircha placeholder
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Audio test: ${test['title']} boshlanmoqda...'),
        backgroundColor: const Color(0xFF2196F3),
      ),
    );
  }
}