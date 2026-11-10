import 'package:dio/dio.dart';

import '../helpers/api_client.dart';
import '../model/pembayaran.dart';

class PembayaranService {
  Future<List<Pembayaran>> listData() async {
    final Response response = await ApiClient().get('pembayaran');
    final List data = response.data as List;
    List<Pembayaran> result = data
        .map((json) => Pembayaran.fromJson(json))
        .toList();
    return result;
  }

  Future<Pembayaran> simpan(Pembayaran pembayaran) async {
    var data = pembayaran.toJson();
    final Response response = await ApiClient().post('pembayaran', data);
    return Pembayaran.fromJson(barisPertama(response.data));
  }

  Future<Pembayaran> ubah(Pembayaran pembayaran, String id) async {
    var data = pembayaran.toJson();
    final Response response = await ApiClient().patch(
      'pembayaran?id=eq.$id',
      data,
    );
    return Pembayaran.fromJson(barisPertama(response.data));
  }

  Future<Pembayaran> getById(String id) async {
    final Response response = await ApiClient().get('pembayaran?id=eq.$id');
    return Pembayaran.fromJson(barisPertama(response.data));
  }

  Future<Pembayaran> hapus(String id) async {
    final Response response = await ApiClient().delete('pembayaran?id=eq.$id');
    return Pembayaran.fromJson(barisPertama(response.data));
  }
}
