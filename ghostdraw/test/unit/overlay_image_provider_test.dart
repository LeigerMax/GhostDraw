import 'package:flutter_test/flutter_test.dart';
import 'package:ghostdraw/providers/overlay_image_provider.dart';

void main() {
  group('OverlayImageProvider Tests', () {
    late OverlayImageProvider provider;

    setUp(() {
      provider = OverlayImageProvider();
    });

    test('should have initial default state', () {
      expect(provider.overlayImage.hasImage, isFalse);
      expect(provider.overlayImage.opacity, equals(1.0));
      expect(provider.overlayImage.scale, equals(1.0));
      expect(provider.overlayImage.rotation, equals(0.0));
      expect(provider.overlayImage.positionX, equals(0.0));
      expect(provider.overlayImage.positionY, equals(0.0));
    });

    test('should update opacity correctly', () {
      const newOpacity = 0.5;
      provider.updateOpacity(newOpacity);
      
      expect(provider.overlayImage.opacity, equals(newOpacity));
    });

    test('should update scale correctly', () {
      const newScale = 2.0;
      provider.updateScale(newScale);
      
      expect(provider.overlayImage.scale, equals(newScale));
    });

    test('should update rotation correctly', () {
      const newRotation = 1.57; // ~90 degrés
      provider.updateRotation(newRotation);
      
      expect(provider.overlayImage.rotation, equals(newRotation));
    });

    test('should update position correctly', () {
      const newX = 100.0;
      const newY = 200.0;
      provider.updatePosition(newX, newY);
      
      expect(provider.overlayImage.positionX, equals(newX));
      expect(provider.overlayImage.positionY, equals(newY));
    });

    test('should reset transforms correctly', () {
      // Modifie d'abord les valeurs
      provider.updateScale(2.0);
      provider.updateRotation(1.57);
      provider.updatePosition(100.0, 200.0);
      
      // Vérifie que les valeurs ont changé
      expect(provider.overlayImage.scale, equals(2.0));
      expect(provider.overlayImage.rotation, equals(1.57));
      expect(provider.overlayImage.positionX, equals(100.0));
      expect(provider.overlayImage.positionY, equals(200.0));
      
      // Reset
      provider.resetTransforms();
      
      // Vérifie que les transformations sont remises à zéro
      expect(provider.overlayImage.scale, equals(1.0));
      expect(provider.overlayImage.rotation, equals(0.0));
      expect(provider.overlayImage.positionX, equals(0.0));
      expect(provider.overlayImage.positionY, equals(0.0));
    });

    test('should clear image correctly', () {
      // Simulate having an image (we can't easily test file selection in unit tests)
      provider.updateOpacity(0.5);
      
      provider.clearImage();
      
      expect(provider.overlayImage.hasImage, isFalse);
      expect(provider.overlayImage.opacity, equals(1.0)); // Reset to default
    });
  });
}
