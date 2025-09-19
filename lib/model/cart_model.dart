class Cart{
  String id;
  String productId;
  double noOfPairs;
  double size;

//<editor-fold desc="Data Methods">
  Cart({
    required this.id,
    required this.productId,
    required this.noOfPairs,
    required this.size,
  });

  Cart copyWith({
    String? id,
    String? productId,
    double? noOfPairs,
    double? size,
  }) {
    return Cart(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      noOfPairs: noOfPairs ?? this.noOfPairs,
      size: size ?? this.size,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      '_id': this.id,
      'productId': this.productId,
      'noOfPairs': this.noOfPairs,
      'size': this.size,
    };
  }

  factory Cart.fromMap(Map<String, dynamic> map) {
    return Cart(
      id: map['_id']??"",
      productId: map['productId']??"",
      noOfPairs: double.parse((map['noOfPairs']()??"0").toString()),
      size: double.parse((map['size'].t??"0").toString()),
    );
  }

//</editor-fold>
}