import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_state.dart';
import '../../domain/product_service.dart';

class ProductCubit extends Cubit<ProductState> {
  // Cubit ini butuh Service untuk mengambil data (ingat konsep DI!)
  final ProductService _service;

  // Saat pertama kali diciptakan, set lampu ke 'ProductLoading'
  ProductCubit(this._service) : super(ProductLoading());

  // Fungsi yang nanti dipanggil dari UI
  Future<void> fetchAllProducts() async {
    emit(ProductLoading());
    
    try {
      // Sekarang wajib pakai 'await' karena Service butuh waktu memanggil API
      final data = await _service.fetchProducts(); 
      emit(ProductLoaded(data));
    } catch (e) {
      emit(ProductError('Gagal memuat produk: $e'));
    }
  }
}