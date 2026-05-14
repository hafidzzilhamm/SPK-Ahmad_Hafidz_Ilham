import 'package:flutter/material.dart';
import 'package:smartphone/model/smartphone_model.dart';
import 'package:smartphone/controller/api_service.dart';

class SmartphoneFormPage extends StatefulWidget {
  final Smartphone? smartphone;
  const SmartphoneFormPage({super.key, this.smartphone});

  @override
  State<SmartphoneFormPage> createState() => _SmartphoneFormPageState();
}

class _SmartphoneFormPageState extends State<SmartphoneFormPage> {
  final _formKey = GlobalKey<FormState>();
  final ApiService apiService = ApiService();

  late TextEditingController _namaController;
  late TextEditingController _hargaController;
  late TextEditingController _ramController;
  late TextEditingController _kameraController;
  late TextEditingController _bateraiController;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(
      text: widget.smartphone?.namaHp ?? "",
    );
    _hargaController = TextEditingController(
      text: widget.smartphone?.harga.toString() ?? "",
    );
    _ramController = TextEditingController(
      text: widget.smartphone?.ram.toString() ?? "",
    );
    _kameraController = TextEditingController(
      text: widget.smartphone?.kamera.toString() ?? "",
    );
    _bateraiController = TextEditingController(
      text: widget.smartphone?.baterai.toString() ?? "",
    );
  }

  void _submitData() async {
    if (_formKey.currentState!.validate()) {
      Smartphone newHp = Smartphone(
        id: widget.smartphone?.id,
        namaHp: _namaController.text,
        harga: _parseNumber(_hargaController.text),
        ram: _parseNumber(_ramController.text),
        kamera: _parseNumber(_kameraController.text),
        baterai: _parseNumber(_bateraiController.text),
      );

      try {
        if (widget.smartphone == null) {
          await apiService.addSmartphone(newHp);
        } else {
          await apiService.updateSmartphone(newHp);
        }
      } catch (error) {
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.toString())));
        return;
      }

      if (!mounted) return;
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _hargaController.dispose();
    _ramController.dispose();
    _kameraController.dispose();
    _bateraiController.dispose();
    super.dispose();
  }

  double _parseNumber(String value) {
    return double.parse(value.trim().replaceAll(',', '.'));
  }

  String? _validateNumber(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return "Harus diisi";
    if (double.tryParse(text.replaceAll(',', '.')) == null) {
      return "Harus berupa angka";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.smartphone == null ? "Tambah Smartphone" : "Edit Smartphone",
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: InputDecoration(labelText: "Nama Smartphone"),
                validator: (v) => v!.isEmpty ? "Harus diisi" : null,
              ),
              TextFormField(
                controller: _hargaController,
                decoration: InputDecoration(
                  labelText: "Harga (Contoh: 3500000)",
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: _validateNumber,
              ),
              TextFormField(
                controller: _ramController,
                decoration: InputDecoration(labelText: "RAM (GB)"),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: _validateNumber,
              ),
              TextFormField(
                controller: _kameraController,
                decoration: InputDecoration(labelText: "Kamera (MP)"),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: _validateNumber,
              ),
              TextFormField(
                controller: _bateraiController,
                decoration: InputDecoration(labelText: "Baterai (mAh)"),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: _validateNumber,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitData,
                child: Text("Simpan Data"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
