

class NoteModel{
  int? id;
  String title;
  String dis;

  NoteModel({this.id,required this.title,required this.dis});

  NoteModel.fromMap(Map<String,dynamic> res):
      id=res['id'],
  title=res['title'],
  dis=res['dis'];

  Map<String,Object?> toMap(){
    return {
      'id':id,
      'title':title,
      'dis':dis
    };
  }

}