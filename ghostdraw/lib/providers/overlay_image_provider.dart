import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import '../models/overlay_image_model.dart';

/// Provider pour gérer l'état de l'image superposée
class OverlayImageProvider extends ChangeNotifier {
  final ImagePicker _imagePicker = ImagePicker();
  OverlayImageModel _overlayImage = const OverlayImageModel();

  OverlayImageModel get overlayImage => _overlayImage;

  /// Sélectionne une image depuis la galerie
  Future<void> pickImageFromGallery() async {
    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85, // Optimisation pour les performances
      );

      if (pickedFile != null) {
        _overlayImage = _overlayImage.copyWith(
          imageFile: File(pickedFile.path),
        );
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Erreur lors de la sélection d\'image: $e');
    }
  }

  /// Met à jour l'opacité de l'image
  void updateOpacity(double opacity) {
    _overlayImage = _overlayImage.copyWith(opacity: opacity);
    notifyListeners();
  }

  /// Met à jour l'échelle de l'image
  void updateScale(double scale) {
    _overlayImage = _overlayImage.copyWith(scale: scale);
    notifyListeners();
  }

  /// Met à jour la rotation de l'image
  void updateRotation(double rotation) {
    _overlayImage = _overlayImage.copyWith(rotation: rotation);
    notifyListeners();
  }

  /// Met à jour la position de l'image
  void updatePosition(double x, double y) {
    _overlayImage = _overlayImage.copyWith(
      positionX: x,
      positionY: y,
    );
    notifyListeners();
  }

  /// Remet à zéro l'image sélectionnée
  void clearImage() {
    _overlayImage = const OverlayImageModel();
    notifyListeners();
  }

  /// Remet à zéro les transformations (position, rotation, échelle)
  void resetTransforms() {
    _overlayImage = _overlayImage.copyWith(
      scale: 1.0,
      rotation: 0.0,
      positionX: 0.0,
      positionY: 0.0,
    );
    notifyListeners();
  }
}
