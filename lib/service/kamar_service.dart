import 'package:dio/dio.dart';

import '../helpers/api_client.dart';
import '../model/kamar.dart';

class KamarService {
  Future<List<Kamar>> listData() async {
    final Response response = await ApiClient().get('kamar');
    final List data = response.data as List;
    List<Kamar> result = data.map((json) => Kamar.fromJson(json)).toList();
    return result;
  }

  Future<Kamar> simpan(Kamar kamar) async {
    var data = kamar.toJson();
    final Response response = await ApiClient().post('kamar', data);
    return Kamar.fromJson(barisPertama(response.data));
  }

  Future<Kamar> ubah(Kamar kamar, String id) async {
    var data = kamar.toJson();
    final Response response = await ApiClient().patch('kamar?id=eq.$id', data);
    return Kamar.fromJson(barisPertama(response.data));
  }

  Future<Kamar> getById(String id) async {
    final Response response = await ApiClient().get('kamar?id=eq.$id');
    return Kamar.fromJson(barisPertama(response.data));
  }

  Future<Kamar> hapus(String id) async {
    final Response response = await ApiClient().delete('kamar?id=eq.$id');
    return Kamar.fromJson(barisPertama(response.data));
  }
}
