import 'package:flutter/material.dart';
import '../service/pegawai_service.dart';

class PageAddPegawai extends StatefulWidget {
  const PageAddPegawai({super.key});

  @override
  State<PageAddPegawai> createState() => _PageAddPegawaiState();
}

class _PageAddPegawaiState extends State<PageAddPegawai> {
  final _namaController = TextEditingController();
  final _jabatanController = TextEditingController();
  final _gajiController = TextEditingController();
  final PegawaiService _pegawaiService = PegawaiService();
  final _formKey = GlobalKey<FormState>();

  String? _selectedJenisKelamin; // ✅ Tambahkan variabel untuk dropdown

  void _savePegawai() async {
    if (_formKey.currentState!.validate()) {
      final success = await _pegawaiService.addPegawai(
        _namaController.text,
        _jabatanController.text,
        _gajiController.text,
        _selectedJenisKelamin!, // ✅ kirim jenis kelamin ke service
      );

      if (success) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Pegawai berhasil ditambahkan"),
              backgroundColor: Colors.teal,
            ),
          );
          Navigator.pop(context, true);
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Gagal menambah pegawai"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _jabatanController.dispose();
    _gajiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Tambah Pegawai"),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 4,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "Input Data Pegawai",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _namaController,
                    decoration: InputDecoration(
                      labelText: "Nama",
                      prefixIcon: const Icon(Icons.person_outline),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) =>
                    value!.isEmpty ? "Nama tidak boleh kosong" : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _jabatanController,
                    decoration: InputDecoration(
                      labelText: "Jabatan",
                      prefixIcon: const Icon(Icons.work_outline),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) =>
                    value!.isEmpty ? "Jabatan tidak boleh kosong" : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _gajiController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Gaji",
                      prefixIcon:
                      const Icon(Icons.monetization_on_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) =>
                    value!.isEmpty ? "Gaji tidak boleh kosong" : null,
                  ),
                  const SizedBox(height: 16),

                  // ✅ Dropdown Jenis Kelamin
                  DropdownButtonFormField<String>(
                    value: _selectedJenisKelamin,
                    decoration: InputDecoration(
                      labelText: "Jenis Kelamin",
                      prefixIcon: const Icon(Icons.transgender_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Laki-laki',
                        child: Text('Laki-laki'),
                      ),
                      DropdownMenuItem(
                        value: 'Perempuan',
                        child: Text('Perempuan'),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedJenisKelamin = value;
                      });
                    },
                    validator: (value) =>
                    value == null ? "Pilih jenis kelamin" : null,
                  ),

                  const SizedBox(height: 28),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _savePegawai,
                    icon: const Icon(Icons.save),
                    label: const Text(
                      "Simpan Data",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.cancel_outlined),
                    label: const Text(
                      "Batal",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}