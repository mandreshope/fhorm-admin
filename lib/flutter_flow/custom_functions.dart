import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';

String formatPriceFunction(double? montant) {
  if (montant == null) return '';

  // Formater les nombres avec des points comme séparateurs de milliers
  String minFormatted = montant.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.');

  // Retourner la chaîne formatée
  return "$minFormatted Ar";
}

double? toDoubleFunction(String? value) {
  return double.tryParse(value ?? '');
}

int? toIntFunction(String? value) {
  return int.tryParse(value ?? '');
}

List<TypeCuisineStruct>? toListCuisineFunction(List<int>? ids) {
  if (ids == null) return null;
  return ids.map((e) => TypeCuisineStruct(idTypeCuisine: e)).toList();
}

List<RegionStruct> sortRegionsByNameFunction(List<RegionStruct> data) {
  data.sort((a, b) => a.nomRegion.compareTo(b.nomRegion));
  return data;
}

UtilisateurPageStruct sortUsersByNameFunction(
  UtilisateurPageStruct data,
  bool sortAsc,
) {
  final etabs = data.content;

  if (sortAsc) {
    etabs.sort((a, b) => a.nom.compareTo(b.nom));
  } else {
    etabs.sort((a, b) => b.nom.compareTo(a.nom));
  }

  data.content = etabs;

  return data;
}

List<CategorieEtablissementStruct> sortCategoriesByNameFunction(
    List<CategorieEtablissementStruct> data) {
  data.sort((a, b) => a.nomCategorie.compareTo(b.nomCategorie));
  return data;
}

RegionStruct? toRegionFunction(int? id) {
  if (id == null) return null;
  return RegionStruct(idRegion: id);
}

List<TypeChambreStruct>? toListTypeChambreFunction(List<int>? ids) {
  if (ids == null) return null;
  return ids.map((e) => TypeChambreStruct(idTypeChambre: e)).toList();
}

List<PrixMenuStruct>? toListPrixMenuFunction(List<int>? ids) {
  if (ids == null) return null;
  return ids.map((e) => PrixMenuStruct(idPrixMenu: e)).toList();
}

List<PrixPlatStruct>? toListPrixPlatFunction(List<int>? ids) {
  if (ids == null) return null;
  return ids.map((e) => PrixPlatStruct(idPrixPlat: e)).toList();
}

List<PromotionStruct>? toListPromotionFunction(List<int>? ids) {
  if (ids == null) return null;
  return ids.map((e) => PromotionStruct(idPromotion: e)).toList();
}

CategorieEtablissementStruct? toCategorieFunction(int? id) {
  if (id == null) return null;
  return CategorieEtablissementStruct(idCategorieEtablissement: id);
}

String? toDateServerFunction(DateTime? date) {
  if (date == null) return '';

  String twoDigits(int n) {
    if (n >= 10) return '$n';
    return '0$n';
  }

  String formatDatePayload =
      "${date.year}-${twoDigits(date.month)}-${twoDigits(date.day)}";
  return formatDatePayload;
}

DateTime? dateTimeParseFunction(String? dateString) {
  return DateTime.tryParse(dateString ?? '');
}

Color makeColorTransparentFunction(Color color) {
  return color.withValues(alpha: 0.5);
}

EtablissementPageStruct sortEtablissementsByNameFunction(
  EtablissementPageStruct data,
  bool sortAsc,
) {
  final etabs = data.content;

  if (sortAsc) {
    etabs.sort((a, b) => a.nomEtablissement.compareTo(b.nomEtablissement));
  } else {
    etabs.sort((a, b) => b.nomEtablissement.compareTo(a.nomEtablissement));
  }

  data.content = etabs;

  return data;
}

String formatDateRangeFunction(
  DateTime? startDate,
  DateTime? endDate,
) {
  if (startDate == null || endDate == null) return "";
// Check if the dates are in the same month and year
  if (startDate.month == endDate.month && startDate.year == endDate.year) {
    // Format: "25 - 30 mars"
    final dayStart = startDate.day;
    final dayEnd = endDate.day;
    final monthFormatter = DateFormat.MMMM('fr_FR'); // Month name in French
    final month = monthFormatter.format(startDate);
    return '$dayStart - $dayEnd $month';
  } else if (startDate.year == endDate.year) {
    // Different months, same year: "25 mars - 30 avril"
    final startFormatter = DateFormat('d MMMM', 'fr_FR');
    final endFormatter = DateFormat('d MMMM', 'fr_FR');
    final start = startFormatter.format(startDate);
    final end = endFormatter.format(endDate);
    return '$start - $end';
  } else {
    // Different years: "25 mars 2023 - 30 avril 2024"
    final startFormatter = DateFormat('d MMMM yyyy', 'fr_FR');
    final endFormatter = DateFormat('d MMMM yyyy', 'fr_FR');
    final start = startFormatter.format(startDate);
    final end = endFormatter.format(endDate);
    return '$start - $end';
  }
}

DateTime? parseDateFunction(String? stringDate) {
  return DateTime.tryParse(stringDate ?? '');
}
