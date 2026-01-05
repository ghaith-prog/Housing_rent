import 'package:flutter/material.dart';
import 'package:housing_loc/ContratScreen.dart';
import 'package:housing_loc/models/offre.dart';
import 'package:iconsax/iconsax.dart';

class PropertyDetailsPage extends StatefulWidget {
  final Offre offre;

  const PropertyDetailsPage({
    super.key,
    required this.offre,
  });

  @override
  State<PropertyDetailsPage> createState() => _PropertyDetailsPageState();
}

class _PropertyDetailsPageState extends State<PropertyDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Property Image Gallery
            Container(
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: widget.offre.photos.isNotEmpty 
                    ? NetworkImage(widget.offre.photos.first)
                    : const AssetImage('assets/property1.webp') as ImageProvider,
                  fit: BoxFit.cover,
                ),
              ),
                child: widget.offre.photos.length > 1 
                ? Stack(
                    children: [
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '+${widget.offre.photos.length - 1}',
                            style: const TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ),
                    ],
                  )
                : null,
            ),
            const SizedBox(height: 20),

            // Price and Title
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '\$${widget.offre.prix.toStringAsFixed(0)}/month',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                Row(
                  children: [
                    Icon(Iconsax.star, color: Colors.amber, size: 20),
                    SizedBox(width: 4),
                    Text(
                      "${widget.offre.rating} (${widget.offre.reviewsCount} avis)",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              widget.offre.nomPropriete,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Iconsax.location, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(widget.offre.adresse,
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 20),

            // Features
            const Text(
              'Features',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildFeature(Iconsax.building, '${widget.offre.chambres} rooms'),
                _buildFeature(Iconsax.drop, '${widget.offre.salleDeBains} baths'),
                _buildFeature(Iconsax.ruler, '${widget.offre.grandeur} m²'),
                _buildFeature(Iconsax.car, 
                  widget.offre.parking ? 'Parking' : 'Pas de parking',
                  color: widget.offre.parking ? Colors.blue : Colors.grey,),
              ],
            ),
            const SizedBox(height: 20),

            // Description
            const Text(
              'Description',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              '${widget.offre.description}',
              style: const TextStyle(color: Colors.grey, height: 1.5),
            ),
            // Contact du propriétaire
            if (widget.offre.proprietaireNom != null || widget.offre.proprietaireTel != null) ...[
              const SizedBox(height: 20),
              const Text(
                'Contact Propriétaire',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.offre.proprietaireNom != null)
                      Row(
                        children: [
                          const Icon(Iconsax.user, size: 16),
                          const SizedBox(width: 8),
                          Text(widget.offre.proprietaireNom!),
                        ],
                      ),
                    if (widget.offre.proprietaireTel != null) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Iconsax.call, size: 16),
                          const SizedBox(width: 8),
                          Text(widget.offre.proprietaireTel!),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
            const SizedBox(height: 30),

            // Rent Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ContractScreen(offre: widget.offre,),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Louer maintenant',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeature(IconData icon, String text,{Color? color}) {
    return Column(
      children: [
        Icon(icon, color:color ?? Colors.blue),
        const SizedBox(height: 4),
        Text(text, style: TextStyle(fontSize: 12,color: color ?? Colors.black),textAlign: TextAlign.center,),
      ],
    );
  }
}
