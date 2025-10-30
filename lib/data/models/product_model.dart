import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int? id;
  final String name;
  final double price;
  final double? originalPrice;
  final String image;
  final String category;
  final bool isFavorite;
  final double rating;
  final int reviewCount;

  const Product({
    this.id,
    required this.name,
    required this.price,
    this.originalPrice,
    required this.image,
    required this.category,
    this.isFavorite = false,
    this.rating = 0.0,
    this.reviewCount = 0,
  });

  Product copyWith({
    int? id,
    String? name,
    double? price,
    double? originalPrice,
    String? image,
    String? category,
    bool? isFavorite,
    double? rating,
    int? reviewCount,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      image: image ?? this.image,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'originalPrice': originalPrice,
      'image': image,
      'category': category,
      'isFavorite': isFavorite ? 1 : 0,
      'rating': rating,
      'reviewCount': reviewCount,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as int?,
      name: map['name'] as String,
      price: (map['price'] as num).toDouble(),
      originalPrice: map['originalPrice'] != null ? (map['originalPrice'] as num).toDouble() : null,
      image: map['image'] as String,
      category: map['category'] as String,
      isFavorite: (map['isFavorite'] as int) == 1,
      rating: (map['rating'] as num).toDouble(),
      reviewCount: map['reviewCount'] as int,
    );
  }

  @override
  List<Object?> get props => [id, name, price, originalPrice, image, category, isFavorite, rating, reviewCount];
}