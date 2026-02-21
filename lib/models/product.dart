class Product {
  final int id;
  final String title;
  final double price;
  final String image;
  final String category;
  final String description;
  final Rating rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.category,
    required this.description,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      image: json['thumbnail'],
      category: json['category'],
      description: json['description'],
      rating: Rating(
        rate: (json['rating'] as num).toDouble(),
        count: json['stock'] ?? 0,
      ),
    );
  }
}

class Rating {
  final double rate;
  final int count;

  Rating({required this.rate, required this.count});
}