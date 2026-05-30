import 'package:isar/isar.dart';

// PENTING: Baris di bawah ini pasti akan ERROR GARIS MERAH. 
// Biarkan saja, itu normal! Kita akan perbaiki di langkah selanjutnya.
part 'favorite_crypto.g.dart'; 

@collection
class FavoriteCrypto {
  Id id = Isar.autoIncrement; // ID otomatis dari Isar
  
  late String cryptoId; // Contoh: 'bitcoin'
  late String name;     // Contoh: 'Bitcoin'
  late String symbol;   // Contoh: 'BTC'
}