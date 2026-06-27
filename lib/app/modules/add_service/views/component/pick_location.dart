import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PickLocation extends StatefulWidget {
  final LatLng latLng;

  const PickLocation({Key? key, required this.latLng}) : super(key: key);

  @override
  State<PickLocation> createState() => _PickLocationState();
}

class _PickLocationState extends State<PickLocation> {
  List<Marker> markers = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (markers.isEmpty) {
            Get.defaultDialog(
                title: 'تنبيه!',
                middleText: 'أنت لم تقم باختيار موقع بعد',
                textCancel: 'حسنا');
          } else {
            Get.back(result: markers.first.position);
          }
        },
        child: Text('التقاط'),
      ),
      body: GoogleMap(
        markers: markers.toSet(),
        initialCameraPosition: CameraPosition(target: widget.latLng, zoom: 12),
        mapType: MapType.normal,
        myLocationButtonEnabled: true,
        myLocationEnabled: true,
        onTap: (latLong) {
          setState(() {
            markers.clear();
            markers.add(Marker(
              markerId: MarkerId('1'),
              position: latLong,
            ));
          });
        },
      ),
    );
  }
}
