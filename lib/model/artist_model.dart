class ArtistModel {
  String avatar;
  int id;
  String name;
  int totalTrack;

  ArtistModel({
    required this.avatar,
    required this.id,
    required this.name,
    required this.totalTrack,
  });

  factory ArtistModel.fromJson(Map<String, dynamic> json) {
    return ArtistModel(
      avatar: json['avatar']?.toString() ?? '',
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      name: json['name']?.toString() ?? 'Unknown',
      totalTrack: json['totalTrack'] is int ? json['totalTrack'] : 0,
    );
  }
}
