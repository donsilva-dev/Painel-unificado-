class Product {
  final int number;
  final String name;
  final int quantity;
  final String delivery;
  final String isle;
  final String obs;
  final DateTime createdAt; // 🔹 salva a hora que entrou em preparo

  Product({
    required this.number,
    required this.name,
    required this.quantity,
    required this.delivery,
    required this.isle,
    required this.obs,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Se você quiser converter JSON -> objeto
  // factory Product.fromJson(Map<String, dynamic> json) {
  //   return Product(
  //     number: json['number'],
  //     name: json['name'],
  //     quantity: json['quantity'],
  //     status: json['status'],
  //   );
  // }

  // Para objeto -> JSON
  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'name': name,
      'quantity': quantity,
      'delivery': delivery,
      'isle': isle,
      'obs': obs,
    };
  }
}
