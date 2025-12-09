class CartItem {
  final String name;
  final String image;
  final String price;
  int quantity;

  CartItem({
    required this.name,
    required this.image,
    required this.price,
    this.quantity = 1,
  });
}

class CartStore {
  static final List<CartItem> _items = [];

  static List<CartItem> get items => _items;


  static void addItem(String name, String image, String price) {
    final index = _items.indexWhere((item) => item.name == name);

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(
        CartItem(
          name: name,
          image: image,
          price: price,
        ),
      );
    }
  }

  // نزيد الكمية حق المنتج
  static void increase(String name) {
    _items.firstWhere((item) => item.name == name).quantity++;
  }

  static void decrease(String name) {
    final item = _items.firstWhere((item) => item.name == name);

    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(item);
    }
  }

  static void clear() {
    _items.clear();
  }

  static double get total {
    double sum = 0;

    for (var item in _items) {
      final price =
      double.parse(item.price.replaceAll(RegExp(r'[^0-9]'), ''));
      sum += price * item.quantity;
    }

    return sum;
  }
}
