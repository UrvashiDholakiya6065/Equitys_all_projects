
class FeedModel{
  int? id;
  String title;
  String description;
  String time;
  String distance;
  String pace;
  String image;

  FeedModel({this.title="",this.description="",this.time="",this.distance="",this.pace="",this.image="",this.id
  });

  factory FeedModel.fromJson(Map<String,dynamic> json){
    return FeedModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      time: json['time'],
      distance: json['distance'],
      pace: json['pace'],
      image: json['image'],
    );
  }

  Map<String,dynamic> toMap(){
    return{
      'id':id,
      'title':title,
      'description':description,
      'time':time,
      'distance':distance,
      'pace':pace,
      'image':image
    };
  }
}