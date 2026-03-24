import 'package:flutter_test/flutter_test.dart';
import 'package:ghostdraw/models/overlay_image_model.dart';

void main() {
  group('OverlayImageModel Tests', () {
    test('should create model with default values', () {
      const model = OverlayImageModel();
      
      expect(model.imageFile, isNull);
      expect(model.opacity, equals(1.0));
      expect(model.scale, equals(1.0));
      expect(model.rotation, equals(0.0));
      expect(model.positionX, equals(0.0));
      expect(model.positionY, equals(0.0));
      expect(model.hasImage, isFalse);
    });

    test('should create copy with updated values', () {
      const originalModel = OverlayImageModel(
        opacity: 0.5,
        scale: 1.5,
        rotation: 1.0,
        positionX: 10.0,
        positionY: 20.0,
      );

      final updatedModel = originalModel.copyWith(
        opacity: 0.8,
        scale: 2.0,
      );

      expect(updatedModel.opacity, equals(0.8));
      expect(updatedModel.scale, equals(2.0));
      expect(updatedModel.rotation, equals(1.0)); // Inchangé
      expect(updatedModel.positionX, equals(10.0)); // Inchangé
      expect(updatedModel.positionY, equals(20.0)); // Inchangé
    });
  });
}
