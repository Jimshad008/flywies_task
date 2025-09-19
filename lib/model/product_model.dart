class ProductModel{
String id;
String factoryId;
String name;
String category;
String subcategory;
double setSize;
String setColor;
String productBrand;
String sampleImage;
int noOfPairs;
double minPrice;
double maxPrice;
List reviews;

//<editor-fold desc="Data Methods">
  ProductModel({
    required this.factoryId,
    required this.name,
    required this.category,
    required this.subcategory,
    required this.setSize,
    required this.setColor,
    required this.productBrand,
    required this.sampleImage,
    required this.noOfPairs,
    required this.minPrice,
    required this.maxPrice,
    required this.reviews,
    required this.id,
  });

  ProductModel copyWith({
    String? id,
    String? factoryId,
    String? name,
    String? category,
    String? subcategory,
    double? setSize,
    String? setColor,
    String? productBrand,
    String? sampleImage,
    int? noOfPairs,
    double? minPrice,
    double? maxPrice,
    List? reviews,
  }) {
    return ProductModel(
      id: id ?? this.id,
      factoryId: factoryId ?? this.factoryId,
      name: name ?? this.name,
      category: category ?? this.category,
      subcategory: subcategory ?? this.subcategory,
      setSize: setSize ?? this.setSize,
      setColor: setColor ?? this.setColor,
      productBrand: productBrand ?? this.productBrand,
      sampleImage: sampleImage ?? this.sampleImage,
      noOfPairs: noOfPairs ?? this.noOfPairs,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      reviews: reviews ?? this.reviews,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      '_id': this.id,
      'factoryId': this.factoryId,
      'name': this.name,
      'category': this.category,
      'subcategory': this.subcategory,
      'setSize': this.setSize,
      'setColor': this.setColor,
      'productBrand': this.productBrand,
      'sampleImage': this.sampleImage,
      'noOfPairs': this.noOfPairs,
      'minPrice': this.minPrice,
      'maxPrice': this.maxPrice,
      'reviews': this.reviews,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['_id']??"".toString(),
      factoryId: map['factoryId'].toString()??"",
      name: map['name']??"".toString(),
      category: map['category']??"".toString(),
      subcategory: map['subcategory'] ??"".toString(),
      setSize: double.parse((map['setSize']??'0').toString()),
      setColor: map['setColor'] ??"".toString(),
      productBrand: map['productBrand'] ??"".toString(),
      sampleImage: map['sampleImage'] ??"".toString(),
      noOfPairs:int.parse((map['noOfPairs'] ??"0").toString()),
      minPrice: double.parse((map['minPrice']??'0').toString()),
      maxPrice:double.parse(( map['maxPrice']??'0').toString()),
      reviews: map['reviews'] ??[],
    );
  }

//</editor-fold>
}