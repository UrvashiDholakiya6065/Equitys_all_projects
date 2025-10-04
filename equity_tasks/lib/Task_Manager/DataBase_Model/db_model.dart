class NoteModel {
  int? id;
  String title;
  String dis;
  String date;
  bool isDone;
  String? startTime;
  String? laps;

  NoteModel( {
    this.id,
    this.title = "",
    this.dis ="",
    this.date="",
    this.isDone=false,
    this.startTime,
    this.laps
  });

  factory NoteModel.fromJson(Map<String, dynamic> data) {
    return NoteModel(
        id: data['id'],
        title: data['title']?? "",
        dis: data['dis']?? "",
        date: data['date'] ?? "",
        isDone: data['isDone'] == 1,
       startTime: data['startTime'],
      laps: data['laps']
    );
  }


  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'dis': dis,'date':date,'isDone':isDone == true ? 1 : 0,'startTime':startTime,'laps':laps};
  }
}
