import 'package:get_it/get_it.dart';
import '../../features/product/data/product_repository.dart';
import '../../features/product/domain/product_service.dart';
// Tambahkan import Cubit kita
import '../../features/product/presentation/cubit/product_cubit.dart';

final locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton<ProductRepository>(() => ProductRepository());
  locator.registerFactory<ProductService>(() => ProductService(locator()));
  
  // DAFTARKAN CUBIT KITA DI SINI
  // registerFactory artinya setiap kali halaman dibuka, buat Cubit yang baru agar bersih
  locator.registerFactory<ProductCubit>(() => ProductCubit(locator()));
}