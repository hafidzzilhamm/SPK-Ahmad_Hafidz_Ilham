import 'package:flutter/material.dart';
import 'package:smartphone/controller/api_service.dart';

class UjiPage extends StatelessWidget {
  const UjiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Uji Validasi Spearman")),
      body: FutureBuilder<Map<String, dynamic>>(
        future: ApiService().getPerbandingan(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final result = snapshot.data;
          if (result == null) {
            return const Center(child: Text("Data uji validasi kosong"));
          }

          final data = result['data'] is List ? result['data'] as List : [];
          final spearman = result['spearman'] ?? "-";
          final kategori = result['kategori'] ?? "-";

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Card(
                      color: Colors.blueGrey[900],
                      child: ListTile(
                        title: Text(
                          "Koefisien Spearman: $spearman",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          "Kategori: $kategori",
                          style: const TextStyle(color: Colors.greenAccent),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: SingleChildScrollView(
                          child: DataTable(
                            columns: const [
                              DataColumn(label: Text("Smartphone")),
                              DataColumn(label: Text("WP")),
                              DataColumn(label: Text("VIKOR")),
                              DataColumn(label: Text("Selisih")),
                            ],
                            rows: data.map((item) {
                              final row = item is Map
                                  ? Map<String, dynamic>.from(item)
                                  : <String, dynamic>{};
                              final selisih =
                                  int.tryParse(row['selisih'].toString()) ?? 0;

                              return DataRow(
                                cells: [
                                  DataCell(Text(row['nama']?.toString() ?? "-")),
                                  DataCell(Text(row['wp']?.toString() ?? "-")),
                                  DataCell(
                                    Text(row['vikor']?.toString() ?? "-"),
                                  ),
                                  DataCell(
                                    Text(
                                      "$selisih",
                                      style: TextStyle(
                                        color: selisih > 0
                                            ? Colors.red
                                            : Colors.black,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
