import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/overlay_image_provider.dart';

/// Widget permettant la manipulation interactive de l'image superposée
class InteractiveOverlayImage extends StatefulWidget {
  const InteractiveOverlayImage({super.key});

  @override
  State<InteractiveOverlayImage> createState() => _InteractiveOverlayImageState();
}

class _InteractiveOverlayImageState extends State<InteractiveOverlayImage> {
  // Variables pour la gestion des gestes
  double _initialScale = 1.0;
  double _initialRotation = 0.0;
  
  @override
  Widget build(BuildContext context) {
    return Consumer<OverlayImageProvider>(
      builder: (context, overlayProvider, child) {
        final overlayImage = overlayProvider.overlayImage;
        
        // N'affiche rien si aucune image n'est sélectionnée
        if (!overlayImage.hasImage) {
          return const SizedBox.shrink();
        }

        return Positioned.fill(
          child: Stack(
            children: [
              Positioned(
                left: overlayImage.positionX,
                top: overlayImage.positionY,
                child: GestureDetector(
                  // Gestion du drag (déplacement)
                  onPanUpdate: (details) {
                    overlayProvider.updatePosition(
                      overlayImage.positionX + details.delta.dx,
                      overlayImage.positionY + details.delta.dy,
                    );
                  },
                  
                  // Gestion du zoom et de la rotation
                  onScaleStart: (details) {
                    _initialScale = overlayImage.scale;
                    _initialRotation = overlayImage.rotation;
                  },
                  
                  onScaleUpdate: (details) {
                    // Mise à jour de l'échelle
                    final newScale = (_initialScale * details.scale)
                        .clamp(0.1, 3.0); // Limite entre 10% et 300%
                    overlayProvider.updateScale(newScale);
                    
                    // Mise à jour de la rotation
                    overlayProvider.updateRotation(
                      _initialRotation + details.rotation,
                    );
                  },
                  
                  child: Transform.scale(
                    scale: overlayImage.scale,
                    child: Transform.rotate(
                      angle: overlayImage.rotation,
                      child: Opacity(
                        opacity: overlayImage.opacity,
                        child: Container(
                          constraints: const BoxConstraints(
                            maxWidth: 200,
                            maxHeight: 200,
                          ),
                          decoration: BoxDecoration(
                            // Bordure semi-transparente pour indiquer l'interactivité
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(3),
                            child: Image.file(
                              overlayImage.imageFile!,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.3),
                                    border: Border.all(color: Colors.red),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(
                                    Icons.broken_image,
                                    color: Colors.red,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
