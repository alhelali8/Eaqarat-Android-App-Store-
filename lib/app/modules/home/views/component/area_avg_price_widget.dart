import 'package:eaqarat/domain/entity/area_details.dart';
import 'package:flutter/material.dart';

class AreaAvgPriceWidget extends StatelessWidget {
  final AreaDetails _areaDetails;

  const AreaAvgPriceWidget(this._areaDetails, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Column(
        children: _areaDetails.avgPrice
            .map((e) => Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          e.keys.first
                              .replaceAll('H1', " نصف أول ")
                              .replaceAll('H2', ' نصف ثاني '),
                        ),
                        Text((e.values.first != null
                                ? e.values.first.toString()
                                : '0') +
                            ' ريال')
                      ],
                    ),
                    Divider(),
                  ],
                ))
            .toList(),
      ),
    );
  }
}
