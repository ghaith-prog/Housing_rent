import 'package:flutter/material.dart';
import 'package:housing_loc/constants/Mybutton.dart';
import 'package:housing_loc/constants/Mytextfield.dart';
import 'package:housing_loc/services/contrat_service.dart';
import 'package:iconsax/iconsax.dart';
import 'package:share_plus/share_plus.dart';
import '../models/offre.dart';

class ContractScreen extends StatefulWidget {
  final Offre offre;

  const ContractScreen({super.key, required this.offre});

  @override
  State<ContractScreen> createState() => _ContractScreenState();
}

class _ContractScreenState extends State<ContractScreen> {
  final TextEditingController nomController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();
  
  final ContratService _contratService = ContratService();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contrat de Location'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(70),
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.4),
                    width: 2,
                  ),
                ),
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.arrow_back_ios_new,
                      color: Colors.grey.shade700, size: 26),
                ),
              ),
            const SizedBox(height: 35),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.offre.nomPropriete,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${widget.offre.prix.toStringAsFixed(0)} DT/mois',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.offre.adresse,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            const Text(
              'Générer votre contrat',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Remplissez les informations pour générer votre contrat de location',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),
            
            // Form
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Mytextfield(
                      keyboardtype: TextInputType.text,
                      text: "Nom complet",
                      icon: const Icon(Iconsax.user),
                      controller: nomController,
                    ),
                    const SizedBox(height: 16),
                    Mytextfield(
                      keyboardtype: TextInputType.phone,
                      text: "Téléphone",
                      icon: const Icon(Iconsax.call),
                      controller: phoneController,
                    ),
                    const SizedBox(height: 16),
                    Mytextfield(
                      keyboardtype: TextInputType.streetAddress,
                      text: "Adresse complète",
                      icon: const Icon(Iconsax.location),
                      controller: addressController,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Mytextfield(
                            keyboardtype: TextInputType.datetime,
                            text: "Date de Début (JJ/MM/AAAA)",
                            icon: const Icon(Iconsax.calendar),
                            controller: startDateController,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Mytextfield(
                            keyboardtype: TextInputType.datetime,
                            text: "Date de Fin (JJ/MM/AAAA)",
                            icon: const Icon(Iconsax.calendar),
                            controller: endDateController,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Generate PDF Button
            SizedBox(
              width: double.infinity,
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : Mybutton(
                      text: "Générer le contrat PDF",
                      f: _genererContrat,
                      color: Colors.blueAccent,
                      forcolor: Colors.white,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _genererContrat() async {
    // Validation des champs
    if (nomController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty ||
        startDateController.text.trim().isEmpty ||
        endDateController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez remplir tous les champs'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Parser les dates (format JJ/MM/AAAA)
      final dateDebut = _parseDate(startDateController.text.trim());
      final dateFin = _parseDate(endDateController.text.trim());

      if (dateDebut == null || dateFin == null) {
        throw Exception('Format de date invalide. Utilisez JJ/MM/AAAA');
      }

      if (dateDebut.isAfter(dateFin)) {
        throw Exception('La date de début doit être antérieure à la date de fin');
      }

      // Préparer les informations de la propriété
      final proprieteInfo = {
        'nom_propriete': widget.offre.nomPropriete,
        'adresse': widget.offre.adresse,
        'type_maison': widget.offre.typeMaison,
        'chambres': widget.offre.chambres,
        'salle_de_bains': widget.offre.salleDeBains,
        'grandeur': widget.offre.grandeur,
      };

      // Créer le contrat et générer le PDF
      final pdfPath = await _contratService.creerContrat(
        offreId: widget.offre.id,
        locataireNom: nomController.text.trim(),
        locataireTel: phoneController.text.trim(),
        locataireAdresse: addressController.text.trim(),
        dateDebut: dateDebut,
        dateFin: dateFin,
        prixMensuel: widget.offre.prix,
        proprieteInfo: proprieteInfo,
      );

      // Partager le PDF
      await Share.shareXFiles([XFile(pdfPath)], 
        text: 'Contrat de location pour ${widget.offre.nomPropriete}');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Contrat généré avec succès!'),
            backgroundColor: Colors.green,
          ),
        );

        // Revenir à l'écran précédent
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  DateTime? _parseDate(String dateStr) {
    try {
      final parts = dateStr.split('/');
      if (parts.length == 3) {
        final day = int.parse(parts[0]);
        final month = int.parse(parts[1]);
        final year = int.parse(parts[2]);
        return DateTime(year, month, day);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  void dispose() {
    nomController.dispose();
    phoneController.dispose();
    addressController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    super.dispose();
  }
}