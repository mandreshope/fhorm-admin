// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom actions

import 'package:dio/dio.dart';
import 'dio_service.dart';
import 'package:collection/collection.dart';

Future addEtablissementApiAction(
  EtablissementStruct? etablissement,
  FFUploadedFile? imageProfil,
  List<FFUploadedFile>? imagesGalerie,
  Future Function()? onSuccess,
  Future Function(String? message)? onError,
  TypeCuisinePageStruct? typeCuisineState,
  TypeChambrePageStruct? typeChambreState,
  PrixMenuPageStruct? prixMenusState,
  PrixPlatPageStruct? prixPlatsState,
  PromotionPageStruct? promotionsState,
) async {
  try {
    etablissement?.updateTypesCuisine((v) {
      return v.map((e) {
        final selected = typeCuisineState?.content
            .firstWhereOrNull((s) => s.id == e.idTypeCuisine);
        return TypeCuisineStruct(
          id: selected?.idTypeCuisine,
          idTypeCuisine: selected?.idTypeCuisine,
          nomTypeCuisine: selected?.nomTypeCuisine,
        );
      }).toList();
    });
    etablissement?.updateTypeChambre((v) {
      return v.map((e) {
        final selected = typeChambreState?.content
            .firstWhereOrNull((s) => s.id == e.idTypeChambre);
        return TypeChambreStruct(
          id: selected?.idTypeChambre,
          idTypeChambre: selected?.idTypeChambre,
          nomTypeChambre: selected?.nomTypeChambre,
          descriptionTypeChambre: selected?.descriptionTypeChambre,
          prixChambres: selected?.prixChambres,
          imageTypeChambre: selected?.imageTypeChambre,
        );
      }).toList();
    });
    etablissement?.updatePrixMenus((v) {
      return v.map((e) {
        final selected = prixMenusState?.content
            .firstWhereOrNull((s) => s.id == e.idPrixMenu);
        return PrixMenuStruct(
          id: selected?.id,
          idPrixMenu: selected?.idPrixMenu,
          typePrix: selected?.typePrix,
          montantAriary: selected?.montantAriary,
        );
      }).toList();
    });
    etablissement?.updatePrixPlats((v) {
      return v.map((e) {
        final selected = prixPlatsState?.content
            .firstWhereOrNull((s) => s.id == e.idPrixPlat);
        return PrixPlatStruct(
          id: selected?.id,
          idPrixPlat: selected?.idPrixPlat,
          typePrix: selected?.typePrix,
          montantAriary: selected?.montantAriary,
        );
      }).toList();
    });
    etablissement?.updatePromotions((v) {
      return v.map((e) {
        final selected = promotionsState?.content
            .firstWhereOrNull((s) => s.id == e.idPromotion);
        return PromotionStruct(
          id: selected?.id,
          idPromotion: selected?.idPromotion,
          nomPromotion: selected?.nomPromotion,
          descriptionPromotion: selected?.descriptionPromotion,
          imagePromotion: selected?.imagePromotion,
          imagesGaleriePromotion: selected?.imagesGaleriePromotion,
          dateDebutPromotion: selected?.dateDebutPromotion,
          dateFinPromotion: selected?.dateFinPromotion,
          pourcentageReduction: selected?.pourcentageReduction,
          typePromotion: selected?.typePromotion,
        );
      }).toList();
    });
    var data = FormData.fromMap({
      if (imageProfil != null)
        'imageProfil': MultipartFile.fromBytes(
          imageProfil.bytes!,
          filename: imageProfil.name,
          contentType: DioMediaType('image', 'jpeg'),
        ),
      if (imagesGalerie != null && imagesGalerie.isNotEmpty)
        'imagesGalerie': imagesGalerie
            .map((image) => MultipartFile.fromBytes(
                  image.bytes!,
                  filename: image.name,
                  contentType: DioMediaType('image', 'jpeg'),
                ))
            .toList(),
      'etablissement': MultipartFile.fromString(
        jsonEncode(etablissement?.toMap()),
        contentType: DioMediaType("application", "json"),
      ),
    });
    debugPrint('data: ${jsonEncode(etablissement?.toMap())}');
    final res = await DioService.instance.uploadPost(
      '/api/v1/${FFAppConstants.etablissementEndpoint}',
      data: data,
      onSendProgress: (sent, total) {
        final progress = sent.toDouble() / total.toDouble();
        debugPrint('upload progress: $progress ($sent/$total)');
      },
    );
    if ((res.statusCode ?? 0) >= 200 && (res.statusCode ?? 0) < 300) {
      debugPrint('success');
      onSuccess?.call();
    } else {
      debugPrint('error: ${res.statusMessage}');
      onError?.call(res.statusMessage);
    }
  } catch (e) {
    debugPrint('error: $e');
    onError?.call(e.toString());
  }
}
