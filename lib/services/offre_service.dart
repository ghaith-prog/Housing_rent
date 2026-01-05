import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/offre.dart';

class OffreService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<Offre>> getAllOffres() async {
    try {
      final response = await _supabase
          .from('offres')
          .select()
          .order('created_at', ascending: false);
      
      return (response as List)
          .map((offre) => Offre.fromJson(offre))
          .toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des offres: $e');
    }
  }

  Future<Offre?> getOffreById(String id) async {
    try {
      final response = await _supabase
          .from('offres')
          .select()
          .eq('id', id)
          .single();
      
      return Offre.fromJson(response);
    } catch (e) {
      print('Erreur lors du chargement de l\'offre: $e');
      return null;
    }
  }
}