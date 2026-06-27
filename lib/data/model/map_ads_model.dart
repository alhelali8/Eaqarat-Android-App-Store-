import 'package:eaqarat/data/model/map_ad_item_model.dart';

class MapAdsModel {
  final List<MapAdItemModel> items;
  final int countView;
  final List<String> news;

  MapAdsModel(this.items, this.countView, this.news);

  factory MapAdsModel.fromJson(Map<String, dynamic> map) {
    return MapAdsModel(
        (map['data'] as List).map((e) => MapAdItemModel.fromJson(e)).toList(),
        map['count_view'],
        ((map['new'] as List).first['addNewAd'] as List)
            .map((e) => e['text'])
            .toList()
            .cast());
  }
}
