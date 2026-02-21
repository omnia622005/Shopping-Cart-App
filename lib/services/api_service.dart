import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import '../models/product.dart';

class ApiService {
  late final Dio _dio;

  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ));

    _dio.httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () {
        final client = HttpClient();
        client.badCertificateCallback =
            (X509Certificate cert, String host, int port) => true;
        return client;
      },
    );
  }

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await _dio.get('/products');
      // DummyJSON returns an object with a 'products' key containing the list
      if (response.data is Map && response.data['products'] is List) {
        final List<dynamic> data = response.data['products'];
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Unexpected response format');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 525) {
        throw Exception('SSL Error (525). Please try again later.');
      }
      if (e.type == DioExceptionType.connectionTimeout) {
        throw Exception('Connection timed out. Check your internet.');
      }
      throw Exception('Failed to load products: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
