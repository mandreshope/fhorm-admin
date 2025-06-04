// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:dio/dio.dart';
import 'package:collection/collection.dart';
import '../../backend/api_requests/interceptors.dart';

Future getEtablissementByIdApiAction(
    Future Function(EtablissementStruct data)? onSuccess,
    Future Function(String? message)? onError,
    int id) async {
  try {
    final res = await DioService.instance.get(
      path: '/api/v2/${FFAppConstants.etablissementEndpoint}/$id',
    );
    if ((res.statusCode ?? 0) >= 200 && (res.statusCode ?? 0) < 300) {
      final etablissement =
          EtablissementStruct.maybeFromMap(((res.data ?? '')));

      // promotions
      final promotionsRes = await DioService.instance.get(
        path: Uri.tryParse(etablissement?.links
                        .firstWhereOrNull((v) => v.rel == "promotions")
                        ?.href ??
                    '')
                ?.path ??
            '',
      );
      if ((promotionsRes.statusCode ?? 0) >= 200 &&
          (promotionsRes.statusCode ?? 0) < 300) {
        etablissement?.promotions =
            PromotionPageStruct.maybeFromMap(((promotionsRes.data ?? '')))
                ?.content;
      }

      // prixPlats
      final prixPlatsRes = await DioService.instance.get(
        path: Uri.tryParse(etablissement?.links
                        .firstWhereOrNull((v) => v.rel == "prixPlat")
                        ?.href ??
                    '')
                ?.path ??
            '',
      );
      if ((prixPlatsRes.statusCode ?? 0) >= 200 &&
          (prixPlatsRes.statusCode ?? 0) < 300) {
        etablissement?.prixPlat =
            PrixPlatStruct.maybeFromMap(((prixPlatsRes.data ?? '')));
      }

      // // etablissementTypeCuisines
      final etablissementTypeCuisinesRes = await DioService.instance
          .get(path: "/api/v1/etablissements/$id/etablissementTypeCuisines");
      if ((etablissementTypeCuisinesRes.statusCode ?? 0) >= 200 &&
          (etablissementTypeCuisinesRes.statusCode ?? 0) < 300) {
        etablissement?.typesCuisine =
            List.from((etablissementTypeCuisinesRes.data ?? '[]'))
                .map((v) {
                  final e = TypeCuisineStruct.maybeFromMap(v);
                  return TypeCuisineStruct(
                    id: e?.idTypeCuisine,
                    idTypeCuisine: e?.idTypeCuisine,
                    nomTypeCuisine: e?.nomTypeCuisine,
                    idEtablissement: e?.idEtablissement,
                  );
                })
                .nonNulls
                .toList();
      }

      // etablissementTypeCuisines
      final typeChambresRes = await DioService.instance.get(
        path: Uri.tryParse(etablissement?.links
                        .firstWhereOrNull((v) => v.rel == "typeChambres")
                        ?.href ??
                    '')
                ?.path ??
            '',
      );
      if ((typeChambresRes.statusCode ?? 0) >= 200 &&
          (typeChambresRes.statusCode ?? 0) < 300) {
        etablissement?.typeChambre =
            TypeChambrePageStruct.maybeFromMap(((typeChambresRes.data ?? '')))
                ?.content;
      }

      // prixMenus
      final prixMenusRes = await DioService.instance.get(
        path: Uri.tryParse(etablissement?.links
                        .firstWhereOrNull((v) => v.rel == "prixMenu")
                        ?.href ??
                    '')
                ?.path ??
            '',
      );
      if ((prixMenusRes.statusCode ?? 0) >= 200 &&
          (prixMenusRes.statusCode ?? 0) < 300) {
        etablissement?.prixMenu =
            PrixMenuStruct.maybeFromMap(((prixMenusRes.data ?? '')));
      }

      // idRegion
      final idRegionRes = await DioService.instance.get(
        path: Uri.tryParse(etablissement?.links
                        .firstWhereOrNull((v) => v.rel == "idRegion")
                        ?.href ??
                    '')
                ?.path ??
            '',
      );
      if ((idRegionRes.statusCode ?? 0) >= 200 &&
          (idRegionRes.statusCode ?? 0) < 300) {
        etablissement?.region =
            RegionStruct.maybeFromMap(((idRegionRes.data ?? '')));
      }

      // idCategorieEtablissement
      final idCategorieEtablissementRes = await DioService.instance.get(
        path: Uri.tryParse(etablissement?.links
                        .firstWhereOrNull(
                            (v) => v.rel == "idCategorieEtablissement")
                        ?.href ??
                    '')
                ?.path ??
            '',
      );
      if ((idCategorieEtablissementRes.statusCode ?? 0) >= 200 &&
          (idCategorieEtablissementRes.statusCode ?? 0) < 300) {
        etablissement?.categorieEtablissement =
            CategorieEtablissementStruct.maybeFromMap(
                ((idCategorieEtablissementRes.data ?? '')));
      }

      if (etablissement != null) {
        debugPrint('success: $etablissement');
        onSuccess?.call(etablissement);
      } else {
        debugPrint('parse error: $etablissement');
        onError?.call(res.statusMessage);
      }
    } else {
      debugPrint('error: ${res.statusMessage}');
      onError?.call(res.statusMessage);
    }
  } catch (e) {
    if (e is DioException) {
      debugPrint('error: ${e.response?.data["message"]}');
      onError?.call(e.response?.data["message"]);
      return;
    }
    debugPrint('error: $e');
    onError?.call(e.toString());
  }
}
