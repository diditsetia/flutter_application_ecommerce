class ProductModel {
  final String name;
  final String image;
  final double price;
  final double discPrice;
  bool isFavorite;

  ProductModel({
    required this.name,
    required this.image,
    required this.price,
    required this.discPrice,
    this.isFavorite = false,
  });
}
