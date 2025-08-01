class ProductModel {
  int id;
  String name;
  double price;
  String imageUrl;
  String description;
  int quantity;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
    this.quantity = 1,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'imageUrl': imageUrl,
      'description': description,
      'quantity': quantity,
    };
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    print('DebugJson: $json');
    return ProductModel(
      id: json['id'],
      name: json['name'],
      price: json['price'],
      imageUrl: json['imageUrl'],
      description: json['description'],
      quantity: (json['quantity'] is int) ? json['quantity'] : 1,
    );
  }
}
