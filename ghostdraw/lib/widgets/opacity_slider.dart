import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/overlay_image_provider.dart';

/// Widget slider pour contrôler l'opacité de l'image superposée
class OpacitySlider extends StatelessWidget {
  const OpacitySlider({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<OverlayImageProvider>(
      builder: (context, overlayProvider, child) {
        final overlayImage = overlayProvider.overlayImage;
        final isEnabled = overlayImage.hasImage;
        
        return Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.opacity,
                      color: isEnabled 
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Transparence',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isEnabled 
                          ? null
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${(overlayImage.opacity * 100).round()}%',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isEnabled 
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Icon(
                      Icons.visibility_off,
                      size: 20,
                      color: isEnabled 
                        ? Theme.of(context).colorScheme.onSurfaceVariant
                        : Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.5),
                    ),
                    const SizedBox(width: 8),
                    
                    Expanded(
                      child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 4,
                          thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 8,
                          ),
                          overlayShape: const RoundSliderOverlayShape(
                            overlayRadius: 16,
                          ),
                        ),
                        child: Slider(
                          value: overlayImage.opacity,
                          min: 0.0,
                          max: 1.0,
                          divisions: 20,
                          onChanged: isEnabled 
                            ? overlayProvider.updateOpacity
                            : null,
                          activeColor: isEnabled 
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.3),
                          inactiveColor: isEnabled 
                            ? Theme.of(context).colorScheme.primary.withOpacity(0.3)
                            : Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.1),
                        ),
                      ),
                    ),
                    
                    const SizedBox(width: 8),
                    Icon(
                      Icons.visibility,
                      size: 20,
                      color: isEnabled 
                        ? Theme.of(context).colorScheme.onSurfaceVariant
                        : Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.5),
                    ),
                  ],
                ),
                
                const SizedBox(height: 8),
                Text(
                  isEnabled 
                    ? 'Ajustez la transparence de l\'image superposée'
                    : 'Sélectionnez d\'abord une image',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
