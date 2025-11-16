# Images de l'application Mwendo

Ce dossier contient toutes les images utilisées dans l'application frontend de Mwendo.

## Structure des dossiers

### `/business-travel/`
Images de voyage d'entreprise professionnelles :
- `business-travel-1.jpg` - Image de voyage d'entreprise moderne
- `business-travel-2.jpg` - Terminal d'aéroport
- `airport-terminal.jpg` - Terminal aéroportuaire
- `business-professional.jpg` - Professionnel en voyage

### `/logos/african-tech/`
Logos d'entreprises technologiques africaines :
- `flutterwave-logo.png` - Flutterwave (Nigeria) - Solutions de paiement
- `paystack-logo.png` - Paystack (Nigeria) - Paiements en ligne
- `jumia-logo.png` - Jumia (Pan-africain) - E-commerce

### `/airlines/`
Logos de compagnies aériennes africaines :
- `ethiopian-airlines.png` - Ethiopian Airlines (Éthiopie)
- `kenya-airways.png` - Kenya Airways (Kenya)
- `royal-air-maroc.png` - Royal Air Maroc (Maroc)
- `air-senegal.png` - Air Senegal (Sénégal)

## Utilisation dans l'application

### Composants disponibles

1. **OptimizedImage** - Composant d'image optimisé avec lazy loading
2. **BusinessTravelGallery** - Galerie d'images de voyage d'entreprise
3. **AfricanTechLogos** - Affichage des logos tech africains
4. **AfricanAirlines** - Affichage des logos des compagnies aériennes

### Exemple d'utilisation

```tsx
import BusinessTravelGallery from '../components/ui/BusinessTravelGallery';
import AfricanTechLogos from '../components/ui/AfricanTechLogos';

// Dans votre composant
<BusinessTravelGallery showTitles={true} />
<AfricanTechLogos showLabels={true} />
```

## Optimisations

- **Lazy loading** : Les images se chargent uniquement quand elles sont visibles
- **Compression** : Images optimisées pour le web
- **Formats modernes** : Support WebP avec fallback JPEG/PNG
- **Responsive** : Adaptation automatique aux différentes tailles d'écran

## Sources

- Images de voyage : Unsplash (libres de droits)
- Logos d'entreprises : Wikimedia Commons (libres de droits)
- Logos de compagnies aériennes : Wikimedia Commons (libres de droits)

## Maintenance

Pour ajouter de nouvelles images :
1. Téléchargez l'image dans le dossier approprié
2. Optimisez-la pour le web (compression, redimensionnement)
3. Ajoutez-la aux composants correspondants si nécessaire
4. Mettez à jour cette documentation
