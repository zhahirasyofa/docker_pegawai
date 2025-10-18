import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/model_pegawai.dart';

class PegawaiService {
  static const String baseUrl = "http://192.168.0.6:8085";

  // ✅ Ambil daftar pegawai
  Future<List<ModelListPegawai>> getPegawai() async {
    try {
      final res = await http.get(Uri.parse('$baseUrl/listPegawai.php'));
      if (res.statusCode == 200) {
        return modelListPegawaiFromJson(res.body);
      } else {
        throw Exception("Gagal memuat data pegawai");
      }
    } catch (e) {
      throw Exception("Terjadi kesalahan: $e");
    }
  }

  // ✅ Tambah Pegawai
  Future<bool> addPegawai(
      String nama,
      String jabatan,
      String gaji,
      String jenisKelamin,
      ) async {
    try {
      final res = await http.post(
        Uri.parse('$baseUrl/addPegawai.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'nama': nama,
          'jabatan': jabatan,
          'gaji': gaji,
          'jenis_kelamin': jenisKelamin,
        }),
      );

      // Jika server mengembalikan 200, berarti sukses
      return res.statusCode == 200;
    } catch (e) {
      throw Exception("Gagal menambah pegawai: $e");
    }
  }

  // ✅ Update Pegawai
  Future<bool> updatePegawai(
      String id,
      String nama,
      String jabatan,
      String gaji,
      String jenisKelamin,
      ) async {
    try {
      final res = await http.post(
        Uri.parse('$baseUrl/editPegawai.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'id': id,
          'nama': nama,
          'jabatan': jabatan,
          'gaji': gaji,
          'jenis_kelamin': jenisKelamin,
        }),
      );

      return res.statusCode == 200;
    } catch (e) {
      throw Exception("Gagal memperbarui pegawai: $e");
    }
  }

  // ✅ Hapus Pegawai
  Future<bool> deletePegawai(String id) async {
    try {
      final res = await http.post(
        Uri.parse('$baseUrl/deletePegawai.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'id': id}),
      );

      return res.statusCode == 200;
    } catch (e) {
      throw Exception("Gagal menghapus pegawai: $e");
    }
  }
}