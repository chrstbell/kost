import 'package:dio/dio.dart';

const String _baseUrl = String.fromEnvironment(
  'SUPABASE_URL',
  defaultValue: 'https://mrtypuezaqrxrmlueony.supabase.co/rest/v1/',
);

String _ambilKunci() {
  const kunci = String.fromEnvironment('SUPABASE_KEY');
  if (kunci.isEmpty) {
    throw StateError(
      'SUPABASE_KEY belum diisi. Jalankan dengan '
      '--dart-define-from-file=env.json (lihat README).',
    );
  }
  return kunci;
}

final String _kunci = _ambilKunci();

final Dio dio = Dio(
  BaseOptions(
    baseUrl: _baseUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 10),
    headers: {
      'apikey': _kunci,
      'Authorization': 'Bearer $_kunci',
      'Prefer': 'return=representation',
    },
  ),
);

Map<String, dynamic> barisPertama(dynamic data) {
  final baris = data is List ? data : [data];
  if (baris.isEmpty) throw Exception("Data tidak ditemukan");
  return Map<String, dynamic>.from(baris.first as Map);
}

class ApiClient {
  Future<Response> get(String path) async {
    try {
      final response = await dio.get(Uri.encodeFull(path));
      return response;
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }

  Future<Response> post(String path, dynamic data) async {
    try {
      final response = await dio.post(Uri.encodeFull(path), data: data);
      return response;
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }

  Future<Response> patch(String path, dynamic data) async {
    try {
      final response = await dio.patch(Uri.encodeFull(path), data: data);
      return response;
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }

  Future<Response> delete(String path) async {
    try {
      final response = await dio.delete(Uri.encodeFull(path));
      return response;
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }
}
