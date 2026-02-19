class GameModel {
  int? id;
  String? title;
  String? description;
  double? rating;
  String? posterUrl;
  String? bannerUrl;

  GameModel({
    this.id,
    this.title,
    this.description,
    this.rating,
    this.posterUrl,
    this.bannerUrl,
  });
  
  factory GameModel.fromJson(Map<String, dynamic> json) {
    return GameModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      
      rating: json['rating'],
      posterUrl: json['poster_url'], 
      bannerUrl: json['banner_url'], 
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'rating': rating,
      'poster_url': posterUrl,
      'banner_url': bannerUrl,
    };
  }
}