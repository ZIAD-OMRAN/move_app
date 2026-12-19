import 'package:json_annotation/json_annotation.dart';

part 'meta.g.dart';

@JsonSerializable()
class Meta {
  @JsonKey(name: 'api_version')
  int? apiVersion;
  @JsonKey(name: 'execution_time')
  String? executionTime;

  Meta({this.apiVersion, this.executionTime});

  @override
  String toString() {
    return 'Meta(apiVersion: $apiVersion, executionTime: $executionTime)';
  }

  factory Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);

  Map<String, dynamic> toJson() => _$MetaToJson(this);
}
