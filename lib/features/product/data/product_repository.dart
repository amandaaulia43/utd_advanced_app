import 'package:dio/dio.dart';
import '../domain/product_model.dart';

class ProductRepository {
  // Inisialisasi Dio
  final Dio _dio = Dio();

  ProductRepository() {
    // Pengaturan dasar Dio
    _dio.options.baseUrl = 'https://fakestoreapi.com';
    _dio.options.connectTimeout = const Duration(seconds: 5); // Timeout 5 detik
    
    // Interceptor: Polisi Lalu Lintas untuk mencatat log aktivitas (Request/Response)
    _dio.interceptors.add(LogInterceptor(
      request: true,
      requestHeader: true,
      responseBody: true, // Akan memunculkan log "MENGIRIM REQUEST..." dll di console
      responseHeader: false,
    ));
  }

  // Fungsi ini sekarang berubah menjadi asinkron (Future) karena butuh waktu menunggu internet
  Future<List<Product>> getAllProducts() async {
    try {
      // Melakukan request GET ke endpoint /products
      final response = await _dio.get('/products');
      
      // Mengubah list JSON menjadi list Objek Product
      final List data = response.data;
      return data.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      // Jika internet mati atau server down, lempar error
      throw Exception('Gagal mengambil data dari server: $e');
    }
  }

  Future<Product?> getProductById(String id) async {
    try {
      final response = await _dio.get('/products/$id');
      return Product.fromJson(response.data);
    } catch (e) {
      return null;
    }
  }
}