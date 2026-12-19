import 'package:json_annotation/json_annotation.dart';

part 'torrent.g.dart';

@JsonSerializable()
class Torrent {
  String? url;
  String? hash;
  String? quality;
  String? type;
  @JsonKey(name: 'is_repack')
  String? isRepack;
  @JsonKey(name: 'video_codec')
  String? videoCodec;
  @JsonKey(name: 'bit_depth')
  String? bitDepth;
  @JsonKey(name: 'audio_channels')
  String? audioChannels;
  int? seeds;
  int? peers;
  String? size;
  @JsonKey(name: 'size_bytes')
  int? sizeBytes;
  @JsonKey(name: 'date_uploaded')
  String? dateUploaded;
  @JsonKey(name: 'date_uploaded_unix')
  int? dateUploadedUnix;

  Torrent({
    this.url,
    this.hash,
    this.quality,
    this.type,
    this.isRepack,
    this.videoCodec,
    this.bitDepth,
    this.audioChannels,
    this.seeds,
    this.peers,
    this.size,
    this.sizeBytes,
    this.dateUploaded,
    this.dateUploadedUnix,
  });

  @override
  String toString() {
    return 'Torrent(url: $url, hash: $hash, quality: $quality, type: $type, isRepack: $isRepack, videoCodec: $videoCodec, bitDepth: $bitDepth, audioChannels: $audioChannels, seeds: $seeds, peers: $peers, size: $size, sizeBytes: $sizeBytes, dateUploaded: $dateUploaded, dateUploadedUnix: $dateUploadedUnix)';
  }

  factory Torrent.fromJson(Map<String, dynamic> json) {
    return _$TorrentFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TorrentToJson(this);
}
