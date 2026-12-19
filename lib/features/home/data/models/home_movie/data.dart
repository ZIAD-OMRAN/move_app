import 'package:json_annotation/json_annotation.dart';

import 'movie.dart';

part 'data.g.dart';

@JsonSerializable()
class Data {
  @JsonKey(name: 'movie_count')
  int? movieCount;
  int? limit;
  @JsonKey(name: 'page_number')
  int? pageNumber;
  List<Movie>? movies;

  Data({this.movieCount, this.limit, this.pageNumber, this.movies});

  @override
  String toString() {
    return 'Data(movieCount: $movieCount, limit: $limit, pageNumber: $pageNumber, movies: $movies)';
  }

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
