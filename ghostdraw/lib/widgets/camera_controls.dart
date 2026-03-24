import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:camera/camera.dart';
import '../providers/overlay_image_provider.dart';
import '../services/camera_service.dart';

/// Contrôles pour l'écran caméra
class CameraControls extends StatelessWidget {
  const CameraControls({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // Barre supérieure avec bouton retour et contrôles
          const _TopBar(),
          
          const Spacer(),
          
          // Barre inférieure avec contrôles
          const _BottomBar(),
        ],
      ),
    );
  }
}

/// Barre supérieure avec bouton retour et informations
class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          // Bouton retour
          _ControlButton(
            icon: Icons.arrow_back,
            onPressed: () => Navigator.of(context).pop(),
            tooltip: 'Retour',
          ),
          
          const Spacer(),
          
          // Indicateur d'opacité
          Consumer<OverlayImageProvider>(
            builder: (context, overlayProvider, child) {
              final opacity = overlayProvider.overlayImage.opacity;
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.opacity,
                      color: Colors.white,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${(opacity * 100).round()}%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Barre inférieure avec contrôles principaux
class _BottomBar extends StatelessWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Bouton reset transformations
          Consumer<OverlayImageProvider>(
            builder: (context, overlayProvider, child) {
              return _ControlButton(
                icon: Icons.refresh,
                onPressed: overlayProvider.resetTransforms,
                tooltip: 'Réinitialiser position',
              );
            },
          ),
          
          // Bouton switch caméra
          Consumer<CameraService>(
            builder: (context, cameraService, child) {
              final canSwitch = cameraService.cameras.length > 1;
              return _ControlButton(
                icon: Icons.flip_camera_ios,
                onPressed: canSwitch ? cameraService.switchCamera : null,
                tooltip: 'Changer de caméra',
              );
            },
          ),
          
          // Bouton torche
          Consumer<CameraService>(
            builder: (context, cameraService, child) {
              final isFlashOn = cameraService.controller?.value.flashMode == FlashMode.torch;
              return _ControlButton(
                icon: isFlashOn ? Icons.flash_on : Icons.flash_off,
                onPressed: cameraService.toggleFlash,
                tooltip: isFlashOn ? 'Éteindre la torche' : 'Allumer la torche',
                isActive: isFlashOn,
              );
            },
          ),
          
          // Slider d'opacité compact
          Consumer<OverlayImageProvider>(
            builder: (context, overlayProvider, child) {
              return _OpacitySliderCompact(
                opacity: overlayProvider.overlayImage.opacity,
                onChanged: overlayProvider.updateOpacity,
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Bouton de contrôle stylisé
class _ControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String tooltip;
  final bool isActive;

  const _ControlButton({
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Container(
        decoration: BoxDecoration(
          color: isActive 
            ? Colors.white.withOpacity(0.3)
            : Colors.black54,
          borderRadius: BorderRadius.circular(25),
          border: isActive 
            ? Border.all(color: Colors.white, width: 2)
            : null,
        ),
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(
            icon,
            color: Colors.white,
            size: 24,
          ),
          iconSize: 24,
        ),
      ),
    );
  }
}

/// Slider d'opacité compact pour l'écran caméra
class _OpacitySliderCompact extends StatelessWidget {
  final double opacity;
  final ValueChanged<double> onChanged;

  const _OpacitySliderCompact({
    required this.opacity,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.opacity,
            color: Colors.white,
            size: 16,
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 2,
              thumbShape: const RoundSliderThumbShape(
                enabledThumbRadius: 6,
              ),
              overlayShape: const RoundSliderOverlayShape(
                overlayRadius: 12,
              ),
              activeTrackColor: Colors.white,
              inactiveTrackColor: Colors.white30,
              thumbColor: Colors.white,
              overlayColor: Colors.white24,
            ),
            child: Slider(
              value: opacity,
              min: 0.0,
              max: 1.0,
              divisions: 10,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
