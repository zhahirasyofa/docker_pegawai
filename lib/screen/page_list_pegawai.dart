import 'package:flutter/material.dart';
import '../model/model_pegawai.dart';
import '../service/pegawai_service.dart';
import 'page_add_pegawai.dart';
import 'page_edit_page.dart'; // ✅ perbaikan nama file

class PageListPegawai extends StatefulWidget {
  const PageListPegawai({super.key});

  @override
  State<PageListPegawai> createState() => _PageListPegawaiState();
}

class _PageListPegawaiState extends State<PageListPegawai> {
  final PegawaiService _pegawaiService = PegawaiService();
  late Future<List<ModelListPegawai>> _futurePegawai;

  @override
  void initState() {
    super.initState();
    _futurePegawai = _pegawaiService.getPegawai();
  }

  Future<void> _refreshData() async {
    setState(() {
      _futurePegawai = _pegawaiService.getPegawai();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "Data Pegawai",
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        elevation: 4,
      ),
      body: FutureBuilder<List<ModelListPegawai>>(
        future: _futurePegawai,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.blueGrey),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text("Terjadi kesalahan: ${snapshot.error}"),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                "Belum ada data pegawai",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          final pegawaiList = snapshot.data!;
          return RefreshIndicator(
            onRefresh: _refreshData,
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: pegawaiList.length,
              itemBuilder: (context, index) {
                final p = pegawaiList[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 8, horizontal: 16),
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue[300],
                      child: Text(
                        p.nama.isNotEmpty
                            ? p.nama.substring(0, 1).toUpperCase()
                            : "?",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      p.nama,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        "Jabatan: ${p.jabatan}\n"
                            "Jenis Kelamin: ${p.jeniskelamin}\n"
                            "Gaji: Rp ${p.gaji}",
                        style: const TextStyle(color: Colors.black87, height: 1.3),
                      ),
                    ),
                    isThreeLine: true,
                    trailing: Wrap(
                      spacing: 4,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blueGrey),
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    PageEditPegawai(pegawai: p),
                              ),
                            );
                            _refreshData();
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            final confirm = await showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text("Konfirmasi"),
                                content: Text(
                                    "Yakin ingin menghapus pegawai ${p.nama}?"),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, false),
                                    child: const Text("Batal"),
                                  ),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
                                    ),
                                    onPressed: () =>
                                        Navigator.pop(context, true),
                                    child: const Text("Hapus"),
                                  ),
                                ],
                              ),
                            );

                            if (confirm == true) {
                              await _pegawaiService.deletePegawai(p.id);
                              _refreshData();
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blueGrey,
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PageAddPegawai()),
          );
          _refreshData();
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Tambah Pegawai",
          style: TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }
}