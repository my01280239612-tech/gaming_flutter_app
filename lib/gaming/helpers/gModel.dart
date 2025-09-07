import 'dart:math';

class GamingModel {
  String? id;
  String? title;
  String? thumbnail;
  String? genre;
  String? platform;
  String? releaseDate;
  double? price;

  GamingModel({
    this.id,
    this.title,
    this.thumbnail,
    this.genre,
    this.platform,
    this.releaseDate,
    this.price,
  });

  GamingModel.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    title = json['title'];
    thumbnail = json['thumbnail'];
    genre = json['genre'];
    platform = json['platform'];
    releaseDate = json['release_date'];
    // Simulate a random price between 19.99 and 79.99
    price = 19.99 + Random().nextDouble() * 60;
  }
}