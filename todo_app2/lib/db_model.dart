class NoteModel {
  int? id;
  String title;
  String dis;
  String date;
  int? isDone;

  NoteModel({
    this.id,
     this.title = "",
     this.dis ="",
    this.date="",
    this.isDone

  });

  factory NoteModel.fromJson(Map<String, dynamic> data) {
    return NoteModel(
      id: data['id'],
      title: data['title'],
      dis: data['dis'],
      date: data['date'],
      isDone: data['isDone']
    );
  }


  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'dis': dis,'date':date,'isDone':isDone};
  }
}
