import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),
      appBar: AppBar(
        title: const Text('Yordam'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _helpCard(
            title: 'Obyekt qanday qo‘shiladi?',
            text:
                'Qo‘shish bo‘limiga kiring, obyekt ma’lumotlarini kiriting, joylashuvni oling va saqlash tugmasini bosing.',
          ),
          _helpCard(
            title: 'Saqlangan obyektlarni qayerdan ko‘raman?',
            text: 'Profil bo‘limidagi “Saqlangan obyektlar” menyusini oching.',
          ),
          _helpCard(
            title: 'Joylashuv olinmasa nima qilaman?',
            text:
                'Telefoningizda GPS va joylashuv ruxsatlari yoqilganini tekshiring.',
          ),
          _helpCard(
            title: 'Firebase ishlamasa nima bo‘ladi?',
            text:
                'Obyektlar avval local storage ga saqlanadi. Shuning uchun ma’lumot yo‘qolmaydi.',
          ),
        ],
      ),
    );
  }

  Widget _helpCard({required String title, required String text}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(fontSize: 14, height: 1.6)),
        ],
      ),
    );
  }
}
