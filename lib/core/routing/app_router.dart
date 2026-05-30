import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/product/presentation/pages/product_page.dart';
import '../../features/product/presentation/pages/detail_page.dart';
import '../../features/product/presentation/cubit/product_cubit.dart';
import '../di/injection.dart';
import '../../features/profile/presentation/pages/profile_page.dart'; 
import '../../features/product/presentation/pages/crypto_page.dart';
import '../../features/todo/presentation/pages/todo_page.dart'; 
import '../../features/native/presentation/pages/native_page.dart';
import '../../features/sync/presentation/pages/background_sync_page.dart';
import '../../features/animation/presentation/pages/animation_page.dart'; // Wajib diimport untuk Modul 10

class AppRouter {
  static final router = GoRouter(
    // 1. KEMBALIKAN KE '/' AGAR HALAMAN PERTAMA ADALAH KATALOG
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) {
          return BlocProvider(
            create: (context) => locator<ProductCubit>()..fetchAllProducts(),
            child: const ProductPage(),
          );
        },
      ),
      GoRoute(
        path: '/detail/:id',
        builder: (context, state) {
          final productId = state.pathParameters['id'] ?? '';
          return DetailPage(productid: productId);
        },
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: '/crypto',
        builder: (context, state) => const CryptoPage(),
      ),
      GoRoute(
        path: '/todo',
        builder: (context, state) => const TodoPage(),
      ),
      GoRoute(
        path: '/native',
        builder: (context, state) => const NativePage(),
      ),
      GoRoute(
        path: '/sync',
        builder: (context, state) => const BackgroundSyncPage(),
      ),
      // TAMBAHAN ROUTE UNTUK MODUL 10 (ANIMASI LOTTIE)
      GoRoute(
        path: '/animation',
        builder: (context, state) => const AnimationPage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Error 404')),
      body: const Center(child: Text('Halaman tidak ditemukan!')),
    ),
  );
}