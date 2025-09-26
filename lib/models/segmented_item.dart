
import 'dart:ui';

class SegmentedItem {
  final String id;
  final String imagePath;
  final String maskPath;
  final DateTime timestamp;
  final Map<String, dynamic> metadata;
  final List<Offset> boundingBox;

  SegmentedItem({
    required this.id,
    required this.imagePath,
    required this.maskPath,
    required this.timestamp,
    required this.metadata,
    required this.boundingBox,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'imagePath': imagePath,
      'maskPath': maskPath,
      'timestamp': timestamp.toIso8601String(),
      'metadata': metadata,
      'boundingBox': boundingBox.map((offset) => {
        'x': offset.dx,
        'y': offset.dy,
      }).toList(),
    };
  }

  factory SegmentedItem.fromMap(Map<String, dynamic> map) {
    return SegmentedItem(
      id: map['id'] ?? '',
      imagePath: map['imagePath'] ?? '',
      maskPath: map['maskPath'] ?? '',
      timestamp: DateTime.parse(map['timestamp']),
      metadata: Map<String, dynamic>.from(map['metadata'] ?? {}),
      boundingBox: (map['boundingBox'] as List<dynamic>?)
          ?.map((item) => Offset(
                (item['x'] as num).toDouble(),
                (item['y'] as num).toDouble(),
              ))
          .toList() ?? [],
    );
  }

  SegmentedItem copyWith({
    String? id,
    String? imagePath,
    String? maskPath,
    DateTime? timestamp,
    Map<String, dynamic>? metadata,
    List<Offset>? boundingBox,
  }) {
    return SegmentedItem(
      id: id ?? this.id,
      imagePath: imagePath ?? this.imagePath,
      maskPath: maskPath ?? this.maskPath,
      timestamp: timestamp ?? this.timestamp,
      metadata: metadata ?? this.metadata,
      boundingBox: boundingBox ?? this.boundingBox,
    );
  }
}
