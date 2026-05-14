import 'package:flutter/material.dart';
import 'package:smartphone/controller/api_service.dart';

class VikorProsesPage extends StatefulWidget {
  const VikorProsesPage({super.key});

  @override
  State<VikorProsesPage> createState() => _VikorProsesPageState();
}

class _VikorProsesPageState extends State<VikorProsesPage> {
  bool _isProcessing = true;
  List<dynamic> _dataHasil = [];

  @override
  void initState() {
    super.initState();
    _eksekusiVikor();
  }

  void _eksekusiVikor() async {
    try {
      final hasil = await ApiService().prosesVikor();
      if (!mounted) return;
      setState(() {
        _dataHasil = hasil;
        _isProcessing = false;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
      Navigator.pop(context);
    }
  }

  String _formatNumber(dynamic value, int fractionDigits) {
    if (value == null) return "-";
    if (value is num) return value.toStringAsFixed(fractionDigits);

    final parsed = num.tryParse(value.toString());
    return parsed?.toStringAsFixed(fractionDigits) ?? "-";
  }

  String _textValue(Map<String, dynamic> item, String key, String fallback) {
    final value = item[key] ?? item[fallback];
    return value?.toString() ?? "-";
  }

  Map<String, dynamic> _asResultMap(dynamic item) {
    if (item is Map<String, dynamic>) return item;
    if (item is Map) return Map<String, dynamic>.from(item);
    return <String, dynamic>{};
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Proses Perhitungan VIKOR"),
        backgroundColor: Colors.deepOrange,
      ),
      body: _isProcessing
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _dataHasil.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final item = _dataHasil[index];
                final data = _asResultMap(item);
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.deepOrange,
                      child: Text(
                        "${data['ranking'] ?? index + 1}",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      _textValue(data, 'nama', 'nama_hp'),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Nilai S: ${_formatNumber(data['s'], 4)}"),
                        Text("Nilai R: ${_formatNumber(data['r'], 4)}"),
                        Text("Nilai Q: ${_formatNumber(data['q'], 4)}"),
                      ],
                    ),
                    trailing: const Icon(
                      Icons.trending_up,
                      color: Colors.deepOrange,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
