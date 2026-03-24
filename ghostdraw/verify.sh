#!/bin/bash

echo "🔍 Vérification du MVP GhostDraw..."
echo "=================================="

# Vérification de la structure
echo "📁 Structure du projet:"
echo "✅ Models: $(ls lib/models/ | wc -l) fichier(s)"
echo "✅ Providers: $(ls lib/providers/ | wc -l) fichier(s)"
echo "✅ Services: $(ls lib/services/ | wc -l) fichier(s)"
echo "✅ Screens: $(ls lib/screens/ | wc -l) fichier(s)"
echo "✅ Widgets: $(ls lib/widgets/ | wc -l) fichier(s)"
echo "✅ Theme: $(ls lib/theme/ | wc -l) fichier(s)"

echo ""
echo "🧪 Tests unitaires:"
flutter test --no-pub

echo ""
echo "🔍 Analyse du code:"
flutter analyze --no-pub

echo ""
echo "📋 Dépendances:"
flutter pub deps --style=tree | head -20

echo ""
echo "✅ Vérification terminée!"
echo "📖 Voir DEMO.md pour les détails complets"
