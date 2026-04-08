import 'package:flutter/material.dart';
import 'package:tugasweek1/logic/weekdua.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final data = WeekDua.buatData();
    final hasilFPB = WeekDua.fpb(12, 8);

    return Scaffold(
      appBar: AppBar(title: const Text("Tugas / Tutorial 1.2 Intro Dart")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Isi List:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            ...data.map((baris) => Text(baris.join(" "))),

            const SizedBox(height: 20),

            const Text("Bilangan 1: 12"),
            const Text("Bilangan 2: 8"),
            Text("FPB 12 dan 8 = $hasilFPB"),
          ],
        ),
      ),
    );
  }
}