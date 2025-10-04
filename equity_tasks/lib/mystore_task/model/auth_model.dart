// To parse this JSON data, do
//
//     final cateModel = cateModelFromJson(jsonString);

import 'dart:convert';

class CateModel {
  int id;
  String name;
  String slug;
  String image;
  DateTime? creationAt;
  DateTime? updatedAt;

  CateModel({
     this.id =0,
     this.name="",
     this.slug="",
     this.image="",
     this.creationAt,
     this.updatedAt,
  });

  factory CateModel.fromJson(Map<String, dynamic> json) => CateModel(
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
