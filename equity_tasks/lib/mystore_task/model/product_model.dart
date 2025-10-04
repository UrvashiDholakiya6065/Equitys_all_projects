// To parse this JSON data, do
//
//     final cateModel = cateModelFromJson(jsonString);

import 'dart:convert';

ProductModel cateModelFromJson(String str) => ProductModel.fromJson(json.decode(str));

String cateModelToJson(ProductModel data) => json.encode(data.toJson());

class ProductModel {
  int id;
  String title;
  String slug;
  int price;
  String description;
  Category? category;
  List<String>? images;
  DateTime? creationAt;
  DateTime? updatedAt;

  ProductModel({
     this.id=0,
     this.title="",
     this.slug="",
     this.price=0,
     this.description="",
     this.category,
     this.images,
     this.creationAt,
     this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json["id"],
    title: json["title"],
    slug: json["slug"],
    price: json["price"],
    description: json["description"],
    category: Category.fromJson(json["category"]),
    images: List<String>.from(json["images"].map((x) => x)),
    creationAt: DateTime.parse(json["creationAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "slug": slug,
    "price": price,
    "description": description,
    "category": category!.toJson(),
    "images": List<dynamic>.from(images!.map((x) => x)),
    "creationAt": creationAt!.toIso8601String(),
    "updatedAt": updatedAt!.toIso8601String(),
  };
}

class Category {
  int id;
  String name;
  String slug;
  String image;
  DateTime? creationAt;
  DateTime? updatedAt;

  Category({
     this.id=0,
     this.name="",
     this.slug="",
     this.image="",
     this.creationAt,
     this.updatedAt,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    image: json["image"],
    creationAt: DateTime.parse(json["creationAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "image": image,
    "creationAt": creationAt!.toIso8601String(),
    "updatedAt": updatedAt!.toIso8601String(),
  };
}
