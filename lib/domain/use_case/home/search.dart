import 'package:dartz/dartz.dart';
import 'package:eaqarat/Helper/failure.dart';
import 'package:eaqarat/Helper/use_case.dart';
import 'package:eaqarat/domain/entity/ad.dart';
import 'package:eaqarat/domain/repository/home_repository.dart';

class Search extends UseCase<List<Ad>, SearchParams> {

  final HomeRepository _repository;

  Search(this._repository);
  @override
  Future<Either<Failure, List<Ad>>> call(SearchParams params) {
   return _repository.search(params);
  }
}

class SearchParams {
  final bool isByLowPrice;
  final bool isAcceptBank;

  final String? site;

  final int? propertyAge;
  final int? rooms;
  final int? halls;
  final int? bathrooms;

  SearchParams({
    required this.isAcceptBank,
    required this.isByLowPrice,
    this.site,
    this.propertyAge,
    this.rooms,
    this.halls,
    this.bathrooms,
  });

  String toQuery() {
    String query = '?';
    if (isAcceptBank) query = query + 'bank=1&';
    if (site != null) query = query + 'interface=$site&';
    if (rooms != null) query = query + 'room=$rooms&';
    if (halls != null) query = query + 'hall=$halls&';
    if (bathrooms != null) query = query + 'bathroom=$bathrooms&';
    if (propertyAge != null) query = query + 'coverage=$propertyAge&';
    query + 'oreder=price&&orderType=${isByLowPrice ? 'DESC' : 'ASC'}&';

    return query.substring(0, query.length - 1);
  }
}
