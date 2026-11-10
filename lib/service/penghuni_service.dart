import 'package:dio/dio.dart';

import '../helpers/api_client.dart';
import '../model/kamar.dart';
import '../model/penghuni.dart';
import 'kamar_service.dart';

class PenghuniService {
  Future<List<Penghuni>> listData() async {
    final Response response = await ApiClient().get('penghuni');
    final List data = response.data as List;
    List<Penghuni> result = data
        .map((json) => Penghuni.fromJson(json))
        .toList();
    return result;
  }

  Future<Penghuni> simpan(Penghuni penghuni) async {
    var data = penghuni.toJson();
    final Response response = await ApiClient().post('penghuni', data);
    return Penghuni.fromJson(barisPertama(response.data));
  }

  Future<Penghuni> ubah(Penghuni penghuni, String id) async {
    var data = penghuni.toJson();
    final Response response = await ApiClient().patch(
      'penghuni?id=eq.$id',
      data,
    );
    return Penghuni.fromJson(barisPertama(response.data));
  }

  Future<Penghuni> getById(String id) async {
    final Response response = await ApiClient().get('penghuni?id=eq.$id');
    return Penghuni.fromJson(barisPertama(response.data));
  }

  Future<Penghuni> hapus(String id) async {
    final Response response = await ApiClient().delete('penghuni?id=eq.$id');
    return Penghuni.fromJson(barisPertama(response.data));
  }

  Future<void> sinkronKamar(String nomor) async {
    if (nomor.isEmpty) return;
    final terisi = (await listData()).any((p) => p.kamar == nomor);
    final baru = terisi ? "Terisi" : "Kosong";
    for (final k in await KamarService().listData()) {
      if (k.nomor == nomor && k.status != baru) {
        await KamarService().ubah(
          Kamar(
            id: k.id,
            nomor: k.nomor,
            jenis: k.jenis,
            harga: k.harga,
            status: baru,
            lantai: k.lantai,
            fasilitas: k.fasilitas,
          ),
          k.id!,
        );
        return;
      }
    }
  }
}
