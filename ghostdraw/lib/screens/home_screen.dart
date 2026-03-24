import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/overlay_image_provider.dart';
import '../services/camera_service.dart';
import '../widgets/image_preview_card.dart';
import '../widgets/opacity_slider.dart';
import 'camera_screen.dart';

/// Écran d'accueil pour configurer l'image et ses paramètres
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GhostDraw'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _HeaderSection(),
            const SizedBox(height: 24),
            const ImagePreviewCard(),
            const SizedBox(height: 24),
            const OpacitySlider(),
            const Spacer(),
            const _StartButton(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

/// Section d'en-tête avec titre et description
class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Configuration',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Choisissez une image à superposer sur le flux caméra et ajustez sa transparence.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// Bouton pour démarrer la caméra
class _StartButton extends StatelessWidget {
  const _StartButton();

  @override
  Widget build(BuildContext context) {
    return Consumer<OverlayImageProvider>(
      builder: (context, overlayProvider, child) {
        final hasImage = overlayProvider.overlayImage.hasImage;
        
        return ElevatedButton(
          onPressed: hasImage ? () => _startCamera(context) : null,
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(56),
            backgroundColor: hasImage 
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.surfaceVariant,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.camera_alt,
                color: hasImage 
                  ? Theme.of(context).colorScheme.onPrimary
                  : Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Text(
                hasImage ? 'Démarrer la caméra' : 'Sélectionnez d\'abord une image',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: hasImage 
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Démarre la caméra et navigue vers l'écran caméra
  Future<void> _startCamera(BuildContext context) async {
    // Affiche un indicateur de chargement
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      // Initialise le service caméra
      final cameraService = context.read<CameraService>();
      await cameraService.initialize();

      if (!context.mounted) return;

      // Ferme l'indicateur de chargement
      Navigator.of(context).pop();

      if (cameraService.error != null) {
        // Affiche l'erreur si l'initialisation a échoué
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(cameraService.error!),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
        return;
      }

      // Navigue vers l'écran caméra
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => const CameraScreen(),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      
      // Ferme l'indicateur de chargement
      Navigator.of(context).pop();
      
      // Affiche l'erreur
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur: $e'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }
}
