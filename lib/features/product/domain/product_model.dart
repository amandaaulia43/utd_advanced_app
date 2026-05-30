class Product {
  final String id;
  final String name;
  final String image; // Tambahan properti untuk gambar dari internet

  Product({required this.id, required this.name, required this.image});

  // Fungsi sakti untuk mengubah format JSON dari internet menjadi Objek Dart
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      // FakeStoreAPI menggunakan format angka untuk ID, kita konversi ke String
      id: json['id'].toString(), 
      // FakeStoreAPI menggunakan key 'title' untuk nama produk
      name: json['title'] ?? 'Produk Tanpa Nama', 
      image: json['image'] ?? '',
    );
  }
}