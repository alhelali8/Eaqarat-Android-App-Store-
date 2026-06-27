import 'package:share_plus/share_plus.dart';

Future<void> shareText(String title, String text) async {
  await Share.share('$title', subject: '$text');
}
