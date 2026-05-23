class Asset {
  final String id;
  final String name;
  final String type;
  final String status;
  final double latitude;
  final double longitude;
  final String? imageBase64;

  const Asset({
    required this.id,
    required this.name,
    required this.type,
    required this.status,
    required this.latitude,
    required this.longitude,
    this.imageBase64,
  });

  Map<String, dynamic> toMap() => {
        'name': name,
        'type': type,
        'status': status,
        'latitude': latitude,
        'longitude': longitude,
        'imageBase64': imageBase64 ?? '',
      };

  factory Asset.fromMap(String id, Map<String, dynamic> m) => Asset(
        id: id,
        name: m['name'] ?? '',
        type: m['type'] ?? '',
        status: m['status'] ?? 'Active',
        latitude: (m['latitude'] as num?)?.toDouble() ?? 0.0,
        longitude: (m['longitude'] as num?)?.toDouble() ?? 0.0,
        imageBase64: m['imageBase64'],
      );

  Asset copyWith({
    String? id,
    String? name,
    String? type,
    String? status,
    double? latitude,
    double? longitude,
    String? imageBase64,
  }) =>
      Asset(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        status: status ?? this.status,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        imageBase64: imageBase64 ?? this.imageBase64,
      );
}