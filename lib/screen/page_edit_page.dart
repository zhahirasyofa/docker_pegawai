import 'package:flutter/material.dart';
import '../model/model_pegawai.dart';
import '../service/pegawai_service.dart';

class PageEditPegawai extends StatefulWidget {
  final ModelListPegawai pegawai;
  const PageEditPegawai({super.key, required this.pegawai});

  @override
  State<PageEditPegawai> createState() => _PageEditPegawaiState();
}

class _PageEditPegawaiState extends State<PageEditPegawai> {
  late TextEditingController _namaController;
  late TextEditingController _jabatanController;
  late TextEditingController _gajiController;
  final PegawaiService _pegawaiService = PegawaiService();
  final _formKey = GlobalKey<FormState>();

  String? _selectedJenisKelamin;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.pegawai.nama);
    _jabatanController = TextEditingController(text: widget.pegawai.jabatan);
    _gajiController = TextEditingController(text: widget.pegawai.gaji);

    // ✅ Pastikan hanya "Laki-laki" atau "Perempuan"
    if (widget.pegawai.jeniskelamin == "Laki-laki" ||
        widget.pegawai.jeniskelamin == "Perempuan") {
      _selectedJenisKelamin = widget.pegawai.jeniskelamin;
    } else {
      _selectedJenisKelamin = null;
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _jabatanController.dispose();
    _gajiController.dispose();
    super.dispose();
  }

  void _updatePegawai() async {
    if (_formKey.currentState!.validate()) {
      final success = await _pegawaiService.updatePegawai(
        widget.pegawai.id,
        _namaController.text,
        _jabatanController.text,
        _gajiController.text,
        _selectedJenisKelamin ?? "Laki-laki", // ✅ fallback aman
      );

      if (success) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Data pegawai berhasil diperbarui"),
              backgroundColor: Colors.teal,
            ),
          );
          Navigator.pop(context, true);
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Gagal memperbarui pegawai"),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Edit Pegawai"),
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
                    "Perbarui Data Pegawai",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Nama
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

                  // Jabatan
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

                  // Gaji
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
                      prefixIcon:
                      const Icon(Icons.transgender_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: "Laki-laki",
                        child: Text("Laki-laki"),
                      ),
                      DropdownMenuItem(
                        value: "Perempuan",
                        child: Text("Perempuan"),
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

                  // Tombol Simpan
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _updatePegawai,
                    icon: const Icon(Icons.save),
                    label: const Text(
                      "Simpan Perubahan",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Tombol Batal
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