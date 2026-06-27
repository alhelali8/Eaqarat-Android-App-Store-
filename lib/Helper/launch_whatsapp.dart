import 'dart:io';

import 'package:url_launcher/url_launcher.dart';

void launchWhatsapp(String phone) async {
  String url = Platform.isAndroid
      ? "https://wa.me/$phone"
      : "https://api.whatsapp.com/send?phone=$phone";
  if (await canLaunch(url)) {
    launch(url);
  }
}
void launchPhone(String phone) async{
  final phoneUrl = 'tel://$phone';
  if (await canLaunch(phoneUrl)) launch(phoneUrl);
}