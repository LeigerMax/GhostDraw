import 'dart:io';

/// Modèle représentant l'état de l'image superposée
class OverlayImageModel {
  final File? imageFile;
  final double opacity;
  final double scale;
  final double rotation;
  final double positionX;
  final double positionY;

  const OverlayImageModel({
    this.imageFile,
    this.opacity = 1.0,
    this.scale = 1.0,
    this.rotation = 0.0,
    this.positionX = 0.0,
    this.positionY = 0.0,
  });

  /// Crée une copie avec de nouvelles valeurs
  OverlayImageModel copyWith({
    File? imageFile,
    double? opacity,
    double? scale,
    double? rotation,
    double? positionX,
    double? positionY,
  }) {
    return OverlayImageModel(
      imageFile: imageFile ?? this.imageFile,
      opacity: opacity ?? this.opacity,
      scale: scale ?? this.scale,
      rotation: rotation ?? this.rotation,
      positionX: positionX ?? this.positionX,
      positionY: positionY ?? this.positionY,
    );
  }

  /// Vérifie si une image est sélectionnée
  bool get hasImage => imageFile != null;
}
