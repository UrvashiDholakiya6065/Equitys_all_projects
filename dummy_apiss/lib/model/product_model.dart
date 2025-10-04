class ProductModel{

}


class Product{
  int? id;
  String title;
  String description;
  String category;
  double price;
  double discountPercentage;
  double rating;
  int stock;
  List<String> tags;
  String brand;
  String sku;
  double weight;
  Dimensions dimensions;
  String warrantyInformation;
  String shippingInformation;
  String availabilityStatus;
  Reviews reviews;
  String returnPolicy;
  int minimumOrderQuantity;
  Meta meta;
  List<String> images;
  String thumbnail;

}


class Dimensions{
  double width;
  double height;
  double depth;
}

class Reviews{
  int rating;
  String comment;
  String date;
  String reviewerName;
  String reviewerEmail;
}

class Meta{
  String createdAt;
  String updatedAt;
  String barcode;
  String qrCode;
}

