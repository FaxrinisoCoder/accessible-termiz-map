import 'package:flutter/material.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),
      appBar: AppBar(
        title: const Text('Ilova haqida'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Qulay Muhit Xarita',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 12),
                Text(
                  'Ushbu mobil ilova Termiz shahri va tumanlarida nogironlar aravachasi uchun moslashtirilgan obyektlarni ko‘rsatish uchun yaratilgan.',
                  style: TextStyle(fontSize: 15, height: 1.6),
                ),
                SizedBox(height: 14),
                Text(
                  'Asosiy imkoniyatlar:',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 10),
                Text('• Obyektlarni ko‘rish'),
                Text('• Xarita orqali joylashuvni aniqlash'),
                Text('• Yangi obyekt qo‘shish'),
                Text('• Qulaylik belgilarini belgilash'),
                Text('• Local va Firebase saqlash'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
