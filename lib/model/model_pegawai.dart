// To parse this JSON data, do
//
//     final modelListPegawai = modelListPegawaiFromJson(jsonString);

import 'dart:convert';

List<ModelListPegawai> modelListPegawaiFromJson(String str) => List<ModelListPegawai>.from(json.decode(str).map((x) => ModelListPegawai.fromJson(x)));

String modelListPegawaiToJson(List<ModelListPegawai> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ModelListPegawai {
  String id;
  String nama;
  String jabatan;
  String gaji;
  String jeniskelamin;

  ModelListPegawai({
    required this.id,
    required this.nama,
    required this.jabatan,
    required this.gaji,
    required this.jeniskelamin,
  });

  factory ModelListPegawai.fromJson(Map<String, dynamic> json) => ModelListPegawai(
    id: json["id"],
    nama: json["nama"],
    jabatan: json["jabatan"],
    gaji: json["gaji"],
    jeniskelamin: json["jenis_kelamin"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "jabatan": jabatan,
    "gaji": gaji,
    "jenis_kelamin": jeniskelamin,
  };
}