import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/overlay_image_provider.dart';
import 'services/camera_service.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

/// Point d'entrée principal de l'application
void main() {
  // Assure que les widgets Flutter sont initialisés
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(const GhostDrawApp());
}

/// Widget racine de l'application GhostDraw
class GhostDrawApp extends StatelessWidget {
  const GhostDrawApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Provider pour gérer l'état de l'image superposée
        ChangeNotifierProvider<OverlayImageProvider>(
          create: (_) => OverlayImageProvider(),
        ),
        
        // Provider pour gérer les fonctionnalités caméra
        ChangeNotifierProvider<CameraService>(
          create: (_) => CameraService(),
        ),
      ],
      child: MaterialApp(
        title: 'GhostDraw',
        
        // Configuration du thème
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system, // Suit le thème système
        
        // Configuration du debug
        debugShowCheckedModeBanner: false,
        
        // Écran d'accueil
        home: const HomeScreen(),
        
        // Configuration de la navigation
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(
                builder: (_) => const HomeScreen(),
              );
            default:
              return MaterialPageRoute(
                builder: (_) => const HomeScreen(),
              );
          }
        },
      ),
    );
  }
}
