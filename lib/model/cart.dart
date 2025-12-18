class Cart {
  final int? id;
  final int userId;
  final String date;
  final List<CartItem> products;

  Cart({
    this.id,
    required this.userId,
    required this.date,
    required this.products,
  });

  factory Cart.fromJson(Map<String, dynamic> json) {
    return Cart(
      id: json['id'],
      userId: json['userId'],
      date: json['date'] ?? "",
      products: (json['products'] as List)
          .map((e) => CartItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "date": date,
      "products": products.map((e) => e.toJson()).toList(),
    };
  }
}

class CartItem {
  int productId;
  int quantity;

  CartItem({required this.productId, required this.quantity});

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(productId: json["productId"], quantity: json["quantity"]);
  }

  Map<String, dynamic> toJson() {
    return {"productId": productId, "quantity": quantity};
  }
}
