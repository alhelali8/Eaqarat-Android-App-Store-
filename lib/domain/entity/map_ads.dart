import 'package:eaqarat/data/model/map_ads_model.dart';
import 'package:eaqarat/domain/entity/map_ad_item.dart';

class MapAds extends MapAdsModel {
  final List<MapAdItem> items;

  MapAds(this.items, int countView, List<String> news)
      : super(items, countView, news);

  factory MapAds.fromModel(MapAdsModel mapAdsModel) => MapAds(
      mapAdsModel.items.map((e) => MapAdItem.fromModel(e)).toList(),
      mapAdsModel.countView,
      mapAdsModel.news);
}
