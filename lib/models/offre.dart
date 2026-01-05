class Offre {
  final String id;
  final String typeMaison;
  final int grandeur;
  final int agePropriete;
  final int chambres;
  final int salleDeBains;
  final double prix;
  final String nomPropriete;
  final String adresse;
  final String? description;
  final List<String> photos;
  final double rating;
  final int reviewsCount;
  final bool parking;
  final String? proprietaireNom;
  final String? proprietaireTel;
  final DateTime createdAt;

  Offre({
    required this.id,
    required this.typeMaison,
    required this.grandeur,
    required this.agePropriete,
    required this.chambres,
    required this.salleDeBains,
    required this.prix,
    required this.nomPropriete,
    required this.adresse,
    this.description,
    required this.photos,
    required this.rating,
    required this.reviewsCount,
    required this.parking,
    this.proprietaireNom,
    this.proprietaireTel,
    required this.createdAt,
  });

  factory Offre.fromJson(Map<String, dynamic> json) {
    return Offre(
      id: json['id'],
      typeMaison: json['type_maison'],
      grandeur: json['grandeur'],
      agePropriete: json['age_propriete'],
      chambres: json['chambres'],
      salleDeBains: json['salle_de_bains'],
      prix: (json['prix'] as num).toDouble(),
      nomPropriete: json['nom_propriete'],
      adresse: json['adresse'],
      description: json['description'],
      photos: List<String>.from(json['photos'] ?? []),
      rating: (json['rating'] as num?)?.toDouble() ?? 4.0,
      reviewsCount: json['reviews_count'] ?? 0,
      parking: json['parking'] ?? false,
      proprietaireNom: json['proprietaire_nom'],
      proprietaireTel: json['proprietaire_tel'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}