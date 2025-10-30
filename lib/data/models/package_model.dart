import 'package:equatable/equatable.dart';

class Package extends Equatable {
  final int? id;
  final String name;
  final double price;
  final int duration;
  final List<String> features;
  final bool isPopular;
  final double discount;

  const Package({
    this.id,
    required this.name,
    required this.price,
    required this.duration,
    required this.features,
    this.isPopular = false,
    this.discount = 0.0,
  });

  Package copyWith({
    int? id,
    String? name,
    double? price,
    int? duration,
    List<String>? features,
    bool? isPopular,
    double? discount,
  }) {
    return Package(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      duration: duration ?? this.duration,
      features: features ?? this.features,
      isPopular: isPopular ?? this.isPopular,
      discount: discount ?? this.discount,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'duration': duration,
      'features': features.join('|'),
      'isPopular': isPopular ? 1 : 0,
      'discount': discount,
    };
  }

  factory Package.fromMap(Map<String, dynamic> map) {
    return Package(
      id: map['id'] as int?,
      name: map['name'] as String,
      price: (map['price'] as num).toDouble(),
      duration: map['duration'] as int,
      features: (map['features'] as String).split('|'),
      isPopular: (map['isPopular'] as int) == 1,
      discount: (map['discount'] as num).toDouble(),
    );
  }

  @override
  List<Object?> get props => [id, name, price, duration, features, isPopular, discount];
}