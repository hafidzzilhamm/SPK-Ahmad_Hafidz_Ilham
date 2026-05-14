import 'package:flutter/material.dart';
import 'package:smartphone/view/list_page.dart';
import 'package:smartphone/view/wp_page.dart';
import 'package:smartphone/view/vikor_page.dart';
import 'package:smartphone/view/vikor_proses_page.dart';
import 'package:smartphone/view/wp_proses_page.dart';
import 'package:smartphone/view/uji_page.dart';
import 'package:smartphone/view/vikor_chart_page.dart';

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SPK Smartphone"), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            // TOMBOL CRUD
            SizedBox(
              width: 250,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.edit_note),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SmartphoneListPage()),
                ),
                label: const Text("Kelola Data (CRUD)"),
              ),
            ),
            const SizedBox(height: 20),

            // TOMBOL PROSES VIKOR
            SizedBox(
              width: 250,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.sync),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const VikorProsesPage()),
                ),
                label: const Text("Hitung & Simpan VIKOR"),
              ),
            ),
            const SizedBox(height: 10),

            // TOMBOL PROSES WP
            SizedBox(
              width: 250,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.calculate),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WpProsesPage()),
                ),
                label: const Text("Hitung & Simpan WP"),
              ),
            ),
            const SizedBox(height: 10),

            // TOMBOL LIHAT HASIL WP
            SizedBox(
              width: 250,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[100],
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RankingWPPage()),
                ),
                child: const Text("Ranking Metode WP"),
              ),
            ),
            const SizedBox(height: 10),

            // TOMBOL LIHAT HASIL VIKOR
            SizedBox(
              width: 250,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange[100],
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RankingVikorPage()),
                ),
                child: const Text("Lihat Ranking VIKOR"),
              ),
            ),
            const SizedBox(height: 10),

            SizedBox(
              width: 250,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.compare_arrows),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const UjiPage()),
                ),
                label: const Text("Uji Validasi Spearman"),
              ),
            ),
            const SizedBox(height: 10),

            SizedBox(
              width: 250,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.bar_chart),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const VikorChartPage()),
                ),
                label: const Text("Chart VIKOR"),
              ),
            ),
            const SizedBox(height: 10),

            SizedBox(
              width: 250,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.insert_chart),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WpChartPage()),
                ),
                label: const Text("Chart WP"),
              ),
            ),
            ],
          ),
        ),
      ),
    );
  }
}
