import 'package:json_annotation/json_annotation.dart';

import 'data.dart';
import 'meta.dart';

part 'home_movie.g.dart';

@JsonSerializable()
class HomeMovie {
  String? status;
  @JsonKey(name: 'status_message')
  String? statusMessage;
  Data? data;
  @JsonKey(name: '@meta')
  Meta? meta;

  HomeMovie({this.status, this.statusMessage, this.data, this.meta});

  @override
  String toString() {
    return 'HomeMovie(status: $status, statusMessage: $statusMessage, data: $data, meta: $meta)';
  }

  factory HomeMovie.fromJson(Map<String, dynamic> json) {
    return _$HomeMovieFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HomeMovieToJson(this);
}
