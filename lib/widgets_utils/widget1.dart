import 'package:flutter/material.dart';
import 'package:housing_loc/PropertyDetails.dart';
import 'package:housing_loc/models/offre.dart';
import 'package:housing_loc/services/favourite_service.dart';
import 'package:iconsax/iconsax.dart';
class Widget1 extends StatefulWidget {
  final Offre offre;
  const Widget1({Key? key, required this.offre}) : super(key: key);

  @override
  _Widget1State createState() => _Widget1State();
}

class _Widget1State extends State<Widget1> {
  final FavoritesService _favoritesService = FavoritesService();
Map<String, bool> _favoriteStates = {};

// Ajoutez cette méthode dans _HomePageState
Future<void> _loadFavoriteState(Offre offre) async {
  bool isFavorite = await _favoritesService.isFavorite(offre);
  setState(() {
    _favoriteStates[offre.id] = isFavorite;
  });
}

  @override
  Widget build(BuildContext context) {
    final offre = widget.offre;
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PropertyDetailsPage(offre: offre),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image de la propriété
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: offre.photos.isNotEmpty
                        ? NetworkImage(offre.photos.first)
                        : const AssetImage('assets/property1.webp')
                            as ImageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    // Badge du type de maison
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          offre.typeMaison,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    // Rating
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Iconsax.star,
                              color: Colors.amber,
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              offre.rating.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Informations de la propriété
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Prix et nom
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          offre.nomPropriete,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '${offre.prix.toStringAsFixed(0)} DT',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Localisation
                  Row(
                    children: [
                      const Icon(Iconsax.location,
                          size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          offre.adresse,
                          style: const TextStyle(color: Colors.grey),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Caractéristiques
                  Row(
                    children: [
                      _buildFeatureChip(Iconsax.building, '${offre.chambres}'),
                      const SizedBox(width: 8),
                      _buildFeatureChip(Iconsax.drop, '${offre.salleDeBains}'),
                      const SizedBox(width: 8),
                      _buildFeatureChip(Iconsax.ruler, '${offre.grandeur}m²'),
                      if (offre.parking) ...[
                        const SizedBox(width: 8),
                        _buildFeatureChip(Iconsax.car, 'P',
                            color: Colors.green),
                      ],
                      SizedBox(width: 8),
                      FutureBuilder<bool>(
  future: _favoritesService.isFavorite(offre),
  initialData: false,
  builder: (context, snapshot) {
    return IconButton(
      onPressed: () async {
        await _favoritesService.toggleFavorite(offre);
        setState(() {
          _favoriteStates[offre.id] = !(_favoriteStates[offre.id] ?? false);
        });
      },
      icon: Icon(
        Iconsax.heart,
        color: (_favoriteStates[offre.id] ?? false) ? Colors.red : Colors.grey,
      ),
    );
  },
)
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildFeatureChip(IconData icon, String text, {Color? color}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: (color ?? Colors.blue).withOpacity(0.1),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 14,
          color: color ?? Colors.blue,
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: color ?? Colors.blue,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}
