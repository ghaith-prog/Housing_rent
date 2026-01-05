import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class ContratService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<String> creerContrat({
    required String offreId,
    required String locataireNom,
    required String locataireTel,
    required String locataireAdresse,
    required DateTime dateDebut,
    required DateTime dateFin,
    required double prixMensuel,
    required Map<String, dynamic> proprieteInfo,
  }) async {
    try {
      // Créer le contrat en base
      final response = await _supabase.from('contrats').insert({
        'offre_id': offreId,
        'locataire_nom': locataireNom,
        'locataire_tel': locataireTel,
        'locataire_adresse': locataireAdresse,
        'date_debut': dateDebut.toIso8601String(),
        'date_fin': dateFin.toIso8601String(),
        'prix_mensuel': prixMensuel,
      }).select().single();

      // Générer le PDF
      String pdfPath = await _genererPDF(
        contratId: response['id'],
        locataireNom: locataireNom,
        locataireTel: locataireTel,
        locataireAdresse: locataireAdresse,
        dateDebut: dateDebut,
        dateFin: dateFin,
        prixMensuel: prixMensuel,
        proprieteInfo: proprieteInfo,
      );

      return pdfPath;
    } catch (e) {
      throw Exception('Erreur lors de la création du contrat: $e');
    }
  }

  Future<String> _genererPDF({
    required String contratId,
    required String locataireNom,
    required String locataireTel,
    required String locataireAdresse,
    required DateTime dateDebut,
    required DateTime dateFin,
    required double prixMensuel,
    required Map<String, dynamic> proprieteInfo,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'CONTRAT DE LOCATION',
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 20),
              
              // Informations du locataire
              pw.Text('INFORMATIONS DU LOCATAIRE',
                style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 10),
              pw.Text('Nom: $locataireNom'),
              pw.Text('Téléphone: $locataireTel'),
              pw.Text('Adresse: $locataireAdresse'),
              pw.SizedBox(height: 20),
              
              // Informations de la propriété
              pw.Text('INFORMATIONS DE LA PROPRIÉTÉ',
                style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 10),
              pw.Text('Nom: ${proprieteInfo['nom_propriete']}'),
              pw.Text('Adresse: ${proprieteInfo['adresse']}'),
              pw.Text('Type: ${proprieteInfo['type_maison']}'),
              pw.Text('Chambres: ${proprieteInfo['chambres']}'),
              pw.Text('Salles de bain: ${proprieteInfo['salle_de_bains']}'),
              pw.Text('Surface: ${proprieteInfo['grandeur']} m²'),
              pw.SizedBox(height: 20),
              
              // Termes du contrat
              pw.Text('TERMES DU CONTRAT',
                style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 10),
              pw.Text('Date de début: ${dateDebut.day}/${dateDebut.month}/${dateDebut.year}'),
              pw.Text('Date de fin: ${dateFin.day}/${dateFin.month}/${dateFin.year}'),
              pw.Text('Prix mensuel: ${prixMensuel.toStringAsFixed(2)} DT'),
              pw.SizedBox(height: 30),
              
              pw.Text('Contrat généré le: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}'),
              pw.Text('ID du contrat: $contratId'),
            ],
          );
        },
      ),
    );

    final output = await getApplicationDocumentsDirectory();
    final file = File('${output.path}/contrat_$contratId.pdf');
    await file.writeAsBytes(await pdf.save());

    return file.path;
  }
}