import 'package:flutter/material.dart';
import 'package:smartphone/model/smartphone_model.dart';
import 'package:smartphone/controller/api_service.dart';
import 'package:smartphone/logic_spk.dart';

class RankingVikorPage extends StatelessWidget {
  const RankingVikorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ranking Metode VIKOR"),
        backgroundColor: Colors.deepOrangeAccent,
      ),

      body: FutureBuilder<List<Smartphone>>(
        future: ApiService().getSmartphones(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Tidak ada data untuk dihitung"));
          }

          // 🔥 HITUNG VIKOR
          final rankedData = LogicSPK.hitungVikor(snapshot.data!);

          return ListView.builder(
            itemCount: rankedData.length,
            padding: const EdgeInsets.all(10),
            itemBuilder: (context, index) {
              final hp = rankedData[index];

              return Card(
                elevation: 3,
                child: ListTile(
                  // NOMOR RANKING
                  leading: CircleAvatar(
                    backgroundColor: Colors.deepOrange,
                    child: Text(
                      "${index + 1}",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),

                  // NAMA HP
                  title: Text(
                    hp.namaHp,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  // INFO
                  subtitle: Text(
                    "Harga: Rp${hp.harga.toInt()} | Baterai: ${hp.baterai}mAh",
                  ),

                  // NILAI Q
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Nilai Q",
                        style: TextStyle(fontSize: 10, color: Colors.grey),
                      ),
                      Text(
                        hp.skor?.toStringAsFixed(4) ?? "0",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
