
import 'package:flutter/material.dart';

void main() {
  runApp(const FiTariqiApp());
}

class FiTariqiApp extends StatelessWidget {
  const FiTariqiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fi Tariqi',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isArabic = true;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection:
          isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          title: const Text('في طريقي | Fi Tariqi'),
          centerTitle: true,
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  isArabic = !isArabic;
                });
              },
              child: Text(isArabic ? 'FR' : 'AR'),
            ),
          ],
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.local_taxi,
                  size: 90,
                  color: Colors.blue,
                ),
                const SizedBox(height: 20),
                Text(
                  isArabic
                      ? 'مرحباً بك في طريقي'
                      : 'Bienvenue sur Fi Tariqi',
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  isArabic
                      ? 'تنقّل بسهولة وأمان'
                      : 'Déplacez-vous facilement et en sécurité',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.person),
                    label: Text(
                      isArabic ? 'أنا راكب' : 'Je suis passager',
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.drive_eta),
                    label: Text(
                      isArabic ? 'أنا سائق' : 'Je suis chauffeur',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
