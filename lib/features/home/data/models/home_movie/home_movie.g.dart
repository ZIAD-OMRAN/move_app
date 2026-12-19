// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_movie.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeMovie _$HomeMovieFromJson(Map<String, dynamic> json) => HomeMovie(
  status: json['status'] as String?,
  statusMessage: json['status_message'] as String?,
  data: json['data'] == null
      ? null
      : Data.fromJson(json['data'] as Map<String, dynamic>),
  meta: json['@meta'] == null
      ? null
      : Meta.fromJson(json['@meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$HomeMovieToJson(HomeMovie instance) => <String, dynamic>{
  'status': instance.status,
  'status_message': instance.statusMessage,
  'data': instance.data,
  '@meta': instance.meta,
};
