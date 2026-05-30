import '../data/product_repository.dart';
import 'product_model.dart';

class ProductService {
  final ProductRepository repository;

  ProductService(this.repository);

  // Tambahkan Future dan async
  Future<List<Product>> fetchProducts() async {
    return await repository.getAllProducts(); // Tambahkan await
  }

  Future<Product?> fetchProductDetail(String id) async {
    return await repository.getProductById(id);
  }
}