import 'package:eaqarat/data/model/area_details_model.dart';
import 'package:eaqarat/data/model/review_model.dart';

class AreaDetails extends AreaDetailsModel {
  AreaDetails(
      {required List<ReviewModel> reviews,
      required int avgEducation,
      required int avgInternet,
      required int avgMedical,
      required int avgStreet,
      required int avgWater,
      required List<Map<String, int?>> avgPrice})
      : super(
            reviews: reviews,
            avgEducation: avgEducation,
            avgInternet: avgInternet,
            avgMedical: avgMedical,
            avgStreet: avgStreet,
            avgWater: avgWater,
            avgPrice: avgPrice);

  factory AreaDetails.fromModel(AreaDetailsModel areaDetailsModel) =>
      AreaDetails(
          reviews: areaDetailsModel.reviews,
          avgEducation: areaDetailsModel.avgEducation,
          avgInternet: areaDetailsModel.avgInternet,
          avgMedical: areaDetailsModel.avgMedical,
          avgStreet: areaDetailsModel.avgStreet,
          avgWater: areaDetailsModel.avgWater,
          avgPrice: areaDetailsModel.avgPrice);
}
