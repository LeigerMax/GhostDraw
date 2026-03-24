import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';

/// Service pour gérer les fonctionnalités de la caméra
class CameraService extends ChangeNotifier {
  CameraController? _controller;
  List<CameraDescription> _cameras = [];
  bool _isInitialized = false;
  String? _error;

  CameraController? get controller => _controller;
  bool get isInitialized => _isInitialized;
  String? get error => _error;
  List<CameraDescription> get cameras => _cameras;

  /// Initialise le service caméra
  Future<void> initialize() async {
    try {
      _error = null;
      _cameras = await availableCameras();
      
      if (_cameras.isEmpty) {
        _error = 'Aucune caméra disponible';
        notifyListeners();
        return;
      }

      // Utilise la première caméra (généralement la caméra arrière)
      await _initializeCamera(_cameras.first);
    } catch (e) {
      _error = 'Erreur lors de l\'initialisation de la caméra: $e';
      debugPrint(_error);
      notifyListeners();
    }
  }

  /// Initialise une caméra spécifique
  Future<void> _initializeCamera(CameraDescription camera) async {
    try {
      await _controller?.dispose();
      
      _controller = CameraController(
        camera,
        ResolutionPreset.medium, // Bon compromis qualité/performance
        enableAudio: false, // Pas besoin d'audio pour notre cas d'usage
      );

      await _controller!.initialize();
      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      _error = 'Erreur lors de l\'initialisation du contrôleur: $e';
      _isInitialized = false;
      debugPrint(_error);
      notifyListeners();
    }
  }

  /// Change de caméra (avant/arrière)
  Future<void> switchCamera() async {
    if (_cameras.length < 2) return;

    final currentCamera = _controller?.description;
    final newCamera = _cameras.firstWhere(
      (camera) => camera != currentCamera,
      orElse: () => _cameras.first,
    );

    await _initializeCamera(newCamera);
  }

  /// Active/désactive la torche (si disponible)
  Future<void> toggleFlash() async {
    if (!_isInitialized || _controller == null) return;

    try {
      final flashMode = _controller!.value.flashMode;
      if (flashMode == FlashMode.off) {
        await _controller!.setFlashMode(FlashMode.torch);
      } else {
        await _controller!.setFlashMode(FlashMode.off);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Erreur lors du changement de mode flash: $e');
    }
  }

  /// Nettoie les ressources
  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}
