
class MarkerModel {
   int? id;
   String name;
   String description;
   String markerId;
   double? lat;
   double? lng;

  MarkerModel({
    this.id ,
    this.name = '',
    this.description = '',
    this.markerId='',
    this.lat,
    this.lng
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'markerId':markerId,
      'lat':lat,
      'lng':lng
    };
  }

  factory MarkerModel.fromMap(Map<String, dynamic> map) {
    return MarkerModel(
      id: map['id'],
      name: map['name'],
      description: map['description'] ?? '',
      markerId: map['markerId'],
      lat: map['lat'],
      lng: map['lng']
    );
  }


}
