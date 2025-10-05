class Note {
  final String noteid;
  final String uid;
  final String title;
  final String? content;
  bool isdeleted;

  Note({
    required this.noteid,
    required this.uid,
    required this.title,
    this.content,
    this.isdeleted = false});

  //convert note -> json
  Map<String, dynamic> toJson() {
    return {
      "uid" : uid,
      "title" : title,
      "content" : content ?? '',
      "isdeleted" : isdeleted
    };
  }

  //convert json -> note
   factory Note.fromJson(String noteId, Map<String, dynamic> json){
    return Note(
      noteid: noteId,
      uid : json["uid"],
      title: json["title"],
      content : json["content"] ?? '',
      isdeleted: json["isdeleted"]
       );
   }
}
