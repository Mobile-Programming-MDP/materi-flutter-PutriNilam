import 'package:firebase_database/firebase_database.dart';

class ShoppingService {
  final DatabaseReference _database = FirebaseDatabase.instance.ref(
    'shopping_list',
  );

  Stream<Map<String, dynamic>> getShoppingList() {
    return _database.onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;

      if (data == null) {
        return {};
      }
      return data.map((key, value) {
        return MapEntry(key.toString(), value['name'].toString());
      });
    });
  }

  void addShoppingItem(String item) {
    if (item.trim().isNotEmpty) {
      _database.push().set({'name': item});
    }
  }

  Future<void> removeShoppingItem(String key) async {
    await _database.child(key).remove();
  }
}
