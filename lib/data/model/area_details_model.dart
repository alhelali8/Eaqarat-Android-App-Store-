import 'package:eaqarat/data/model/review_model.dart';

class AreaDetailsModel {
  List<ReviewModel> reviews;
  final int avgWater;
  final int avgInternet;
  final int avgStreet;
  final int avgMedical;
  final int avgEducation;
  final List<Map<String, int?>> avgPrice;

  AreaDetailsModel(
      {required this.reviews,
      required this.avgEducation,
      required this.avgInternet,
      required this.avgMedical,
      required this.avgStreet,
      required this.avgWater,
      required this.avgPrice});

  factory AreaDetailsModel.fromJson(Map<String, dynamic> json) {
    final List<Map<String, int?>> _avgPrice = [];

    try {
      for (final i in (json['avg_price'] as List)) {
        final map = i as Map;
        map.keys.forEach((e) {
          _avgPrice.add({
            e: i[e] != null ? double.tryParse(i[e].toString())?.toInt() : null
          });
        });
      }
    } catch (_) {}

    return AreaDetailsModel(
      reviews: (json['reviews'] as List)
          .map((e) => ReviewModel.formJson(e))
          .toList(),
      avgWater: (json['avg'] as List)[0]['avg_water'] ?? 0,
      avgInternet: (json['avg'] as List)[1]['avg_internet'] ?? 0,
      avgStreet: (json['avg'] as List)[2]['avg_street'] ?? 0,
      avgMedical: (json['avg'] as List)[3]['avg_medical'] ?? 0,
      avgEducation: (json['avg'] as List)[4]['avg_education'] ?? 0,
      avgPrice: _avgPrice,
    );
  }
}
