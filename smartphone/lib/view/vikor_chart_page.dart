import 'package:flutter/material.dart';
import 'package:smartphone/controller/api_service.dart';

class VikorChartPage extends StatelessWidget {
  const VikorChartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return RankingChartPage(
      title: "Visualisasi Skor VIKOR (Q)",
      description: "Semakin rendah batang, semakin baik peringkatnya",
      future: ApiService().getVikorRanking(),
      primaryColor: Colors.deepOrange,
      otherColor: Colors.orangeAccent,
      valueLabel: "Q",
    );
  }
}

class WpChartPage extends StatelessWidget {
  const WpChartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return RankingChartPage(
      title: "Visualisasi Skor WP (V)",
      description: "Semakin tinggi batang, semakin baik peringkatnya",
      future: ApiService().getWpRanking(),
      primaryColor: Colors.blue,
      otherColor: Colors.lightBlueAccent,
      valueLabel: "V",
    );
  }
}

class RankingChartPage extends StatelessWidget {
  final String title;
  final String description;
  final Future<List<dynamic>> future;
  final Color primaryColor;
  final Color otherColor;
  final String valueLabel;

  const RankingChartPage({
    super.key,
    required this.title,
    required this.description,
    required this.future,
    required this.primaryColor,
    required this.otherColor,
    required this.valueLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: primaryColor),
      body: FutureBuilder<List<dynamic>>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("Data kosong. Silakan proses hitung dulu."),
            );
          }

          final data = snapshot.data!
              .map((item) => item is Map
                  ? Map<String, dynamic>.from(item)
                  : <String, dynamic>{})
              .toList();

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      "Grafik Perbandingan Nilai $valueLabel",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: _SimpleBarChart(
                        data: data,
                        primaryColor: primaryColor,
                        otherColor: otherColor,
                        valueLabel: valueLabel,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildLegendItem(primaryColor, "Peringkat 1"),
                        const SizedBox(width: 20),
                        _buildLegendItem(otherColor, "Alternatif Lain"),
                      ],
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

  Widget _buildLegendItem(Color color, String text) {
    return Row(
      children: [
        Container(width: 16, height: 16, color: color),
        const SizedBox(width: 4),
        Text(text),
      ],
    );
  }
}

class _SimpleBarChart extends StatelessWidget {
  final List<Map<String, dynamic>> data;
  final Color primaryColor;
  final Color otherColor;
  final String valueLabel;

  const _SimpleBarChart({
    required this.data,
    required this.primaryColor,
    required this.otherColor,
    required this.valueLabel,
  });

  @override
  Widget build(BuildContext context) {
    final values = data.map((item) => _toDouble(item['skor'])).toList();
    final maxValue = values.fold<double>(0, (max, value) {
      return value > max ? value : max;
    });

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: data.length * 88 < constraints.maxWidth
                ? constraints.maxWidth
                : data.length * 88,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: data.asMap().entries.map((entry) {
                final item = entry.value;
                final value = values[entry.key];
                final ranking = int.tryParse(item['ranking'].toString()) ?? 0;
                final heightFactor = maxValue == 0 ? 0.0 : value / maxValue;
                final barHeight =
                    24 + (constraints.maxHeight - 96) * heightFactor;
                final name = _shortName(item['nama_hp']?.toString() ?? "-");

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "$valueLabel: ${value.toStringAsFixed(4)}",
                          style: TextStyle(
                            fontSize: 11,
                            color: ranking == 1 ? primaryColor : Colors.grey,
                            fontWeight: ranking == 1
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                        const SizedBox(height: 6),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: 32,
                          height: barHeight.isFinite ? barHeight : 24,
                          decoration: BoxDecoration(
                            color: ranking == 1 ? primaryColor : otherColor,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(6),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0;
  }

  String _shortName(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    return parts.isEmpty ? name : parts.first;
  }
}
