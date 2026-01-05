// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:housing_loc/ContratScreen.dart';
import 'package:housing_loc/PropertyDetails.dart';
import 'package:housing_loc/favourites.dart';
import 'package:housing_loc/models/offre.dart';
import 'package:housing_loc/services/offre_service.dart';
import 'package:housing_loc/widgets_utils/widget1.dart';
import 'package:iconsax/iconsax.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomePageState();
}

class _HomePageState extends State<Home> {
  final OffreService _offreService = OffreService();
  List<Offre> _offres = [];
  bool _isLoading = true;
  int _currentIndex = 0;
  bool _isFavorite = false;
  Color? color;
  Future<void> loadoffres() async {
    try {
      final offres = await _offreService.getAllOffres();
      setState(() {
        _offres = offres;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e')),
      );
    }
  }

  void initState() {
    super.initState();
    loadoffres();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Location',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              'Trouvez votre maison de rêve',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _offres.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Iconsax.home_2, size: 64, color: Colors.grey),
                      SizedBox(height: 16),
                      Text(
                        'Aucune offre disponible',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: loadoffres,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _offres.length,
                    itemBuilder: (context, index) {
                      final offre = _offres[index];
                      return Widget1(offre: offre);
                    },
                  ),
                ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          if(index == 1){
            Navigator.push(context, MaterialPageRoute(builder: (context) => Favourites()));
          }
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Iconsax.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.heart),
            label: 'Favoris',
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.document),
            label: 'Contrats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Iconsax.user),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget _buildOffreCard(Offre offre) {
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
                      IconButton(
                          onPressed: () {
                            setState(() {
                              _isFavorite = !_isFavorite;
                              color = _isFavorite ? Colors.red : Colors.white;
                            });
                          },
                          icon: Icon(
                            Iconsax.heart,
                            color: color,
                          ))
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
