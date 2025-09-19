import 'package:ecommerce_seller/model/product_model.dart';

class WishListModel{
  String id;
  String buyerId;
  List<ProductModel> product;

//<editor-fold desc="Data Methods">
  WishListModel({
    required this.id,
    required this.buyerId,
    required this.product,
  });


  WishListModel copyWith({
    String? id,
    String? buyerId,
    List<ProductModel>? product,
  }) {
    return WishListModel(
      id: id ?? this.id,
      buyerId: buyerId ?? this.buyerId,
      product: product ?? this.product,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': this.id,
      'buyerId': this.buyerId,
      'product':product == null
          ? []
          : List<dynamic>.from(product.map((x) => x.toMap())),
    };
  }

  factory WishListModel.fromMap(Map<String, dynamic> map) {
    return WishListModel(
      id: map['id'] as String,
      buyerId: map['buyerId'] as String,
      product: map['product']== null
          ? []:map['product'].length==0?[]
          : List<ProductModel>.from(map['product']!.map((x) => ProductModel.fromMap(x))),
    );
  }

//</editor-fold>
}