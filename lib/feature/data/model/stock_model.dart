import 'package:equatable/equatable.dart';

class Stock extends Equatable {
  final String id;
  final String symbol;
  final String name;
  final String exchange;
  final double price;
  final double changePoints;
  final double changePercentage;
  final bool isUp;

  const Stock({
    required this.id,
    required this.symbol,
    required this.name,
    required this.exchange,
    required this.price,
    required this.changePoints,
    required this.changePercentage,
    required this.isUp,
  });

  Stock copyWith({
    String? id,
    String? symbol,
    String? name,
    String? exchange,
    double? price,
    double? changePoints,
    double? changePercentage,
    bool? isUp,
  }) {
    return Stock(
      id: id ?? this.id,
      symbol: symbol ?? this.symbol,
      name: name ?? this.name,
      exchange: exchange ?? this.exchange,
      price: price ?? this.price,
      changePoints: changePoints ?? this.changePoints,
      changePercentage: changePercentage ?? this.changePercentage,
      isUp: isUp ?? this.isUp,
    );
  }

  @override
  List<Object?> get props => [
    id,
    symbol,
    name,
    exchange,
    price,
    changePoints,
    changePercentage,
    isUp,
  ];
}

