import 'dart:convert';

class StartUpIdeaModel {
  String title;
  String tagLine;
  String desc;
  int vote;
  int share;
  double rating;

  StartUpIdeaModel({
    required this.title,
    required this.tagLine,
    required this.desc,
    required this.vote,
    required this.share,
    required this.rating,
  });

  // Convert Model → JSON String
  String toJson() => json.encode(toMap());

  // Convert Model → Map
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'tagLine': tagLine,
      'desc': desc,
      'vote': vote,
      'share': share,
      'rating': rating,
    };
  }

  // Convert JSON String → Model
  factory StartUpIdeaModel.fromJson(String jsonStr) {
    final map = json.decode(jsonStr);
    return StartUpIdeaModel.fromMap(map);
  }

  // Convert Map → Model
  factory StartUpIdeaModel.fromMap(Map<String, dynamic> map) {
    return StartUpIdeaModel(
      title: map['title'],
      tagLine: map['tagLine'],
      desc: map['desc'],
      vote: map['vote'],
      share: map['share'],
      rating: (map['rating'] as num).toDouble(),
    );
  }
}
