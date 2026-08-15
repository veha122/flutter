class MovieModel {
  final int id;
  final String title;
  final String description;
  final String image;
  final String banner;
  final double rating;
  final double price;
  final bool isNew;
  final bool isPopular;
  final int categoryId;
  final DateTime createdAt;
  final DateTime updatedAt;

  MovieModel({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.banner,
    required this.rating,
    required this.price,
    required this.isNew,
    required this.isPopular,
    required this.categoryId,
    required this.createdAt,
    required this.updatedAt,
  });

  // 🔄 From JSON
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      image: json['image'],
      banner: json['banner'],
      rating: (json['rating'] as num).toDouble(),
      price: double.parse(json['price'].toString()),
      isNew: json['is_new'] == 1,
      isPopular: json['is_popular'] == 1,
      categoryId: json['category_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  // 🔄 To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image': image,
      'banner': banner,
      'rating': rating,
      'price': price.toString(),
      'is_new': isNew ? 1 : 0,
      'is_popular': isPopular ? 1 : 0,
      'category_id': categoryId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}