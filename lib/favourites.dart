import 'package:flutter/material.dart';
import 'package:housing_loc/models/offre.dart';
import 'package:housing_loc/services/favourite_service.dart';
import 'package:housing_loc/services/offre_service.dart';
import 'package:housing_loc/widgets_utils/widget1.dart';
class Favourites extends StatefulWidget {
  const Favourites({super.key});

  @override
  State<Favourites> createState() => _FavouritesState();
}

class _FavouritesState extends State<Favourites> {
  final FavoritesService _favoritesService = FavoritesService();
  final OffreService _offreService = OffreService();
  List<Offre> _favoriteOffres = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final favoriteIds = await _favoritesService.getFavoriteIds();
      final allOffres = await _offreService.getAllOffres();
      
      setState(() {
        _favoriteOffres = allOffres.where(
          (offre) => favoriteIds.contains(offre.id.toString())
        ).toList();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors du chargement des favoris: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Favoris'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _favoriteOffres.isEmpty
              ? const Center(
                  child: Text('Aucun favori'),
                )
              : ListView.builder(
                  itemCount: _favoriteOffres.length,
                  itemBuilder: (context, index) {
                    return Widget1(offre: _favoriteOffres[index]);
                  },
                ),
    );
  }
}

