import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

Description(
  {
    @required title,
  }
) {
  CameraPosition initialCameraPosition = CameraPosition(
    target: LatLng(30.0444, 31.2357),
    zoom: 12,
  );
  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'وصف الاعلان',
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      ),
      sizedBoxH10(),
      Text(
       title ,
      ),
      sizedBoxH10(),
      SizedBox(
        height: 200,
        child: GoogleMap(
          initialCameraPosition: initialCameraPosition,
        ),
      ),
    ],
  );
}
