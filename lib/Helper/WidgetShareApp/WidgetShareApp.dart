import 'dart:ffi';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:url_launcher/url_launcher.dart';

class An {
  static widthQuery() => Get.width;

  static heightQuery() => Get.height;
  static var orientation = MediaQuery.of(Get.context!).orientation;

  //==== button Elevated =======================================================
  static Widget buttonElevated({
    required String name,
    required VoidCallback? onPressed,
    double elevation = 0,
    double radius = 0,
    double? fontSize,
    double width = 100,
    double height = 50,
    Color? colorPrimary,
    shadowColor,
    colorText,
    FontWeight? fontWeight,
    String? fontFamily,
  }) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text("$name",
            style: TextStyle(color: colorText, fontFamily: fontFamily)),
        style: ElevatedButton.styleFrom(
          elevation: elevation,
          primary: colorPrimary,
          alignment: Alignment.center,
          shadowColor: shadowColor,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius)),
          textStyle: TextStyle(fontSize: fontSize, fontWeight: fontWeight),
        ),
      ),
    );
  }

  //====buttonElevated Icon=====================================================
  static Widget buttonElevatedIcon({
    required String name,
    required VoidCallback onPressed,
    required IconData icon,
    onLongPress,
    double elevation = 0,
    double radius = 0,
    String? fontFamily,
    double? fontSize,
    double width = 100,
    double height = 50,
    Color? colorPrimary,
    shadowColor,
    colorText,
    FontWeight? fontWeight,
    Color? colorIcon,
  }) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        onLongPress: onLongPress,
        style: ElevatedButton.styleFrom(
          elevation: elevation,
          primary: colorPrimary,
          alignment: Alignment.center,
          shadowColor: shadowColor,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius)),
          textStyle: TextStyle(fontSize: fontSize, fontWeight: fontWeight),
        ),
        label: Text("$name",
            style: TextStyle(color: colorText, fontFamily: fontFamily)),
        icon: Icon(icon, color: colorIcon),
      ),
    );
  }

  //============= showSnackBar =================================================
  static showSnackBar(String title, Color color) {
    final snackBar = GetSnackBar(title: title, backgroundColor: color);
    Get.showSnackbar(snackBar);
  }

  //============= Widget Text ==================================================
  static text(String text,
      {double? size,
      double? height,
      Color? color,
      String? family,
      FontWeight? fontWeight,
      TextAlign? textAlign,
      VoidCallback? onTap,
      int? maxLines,
      TextOverflow? overflow,
      TextDecoration? decoration}) {
    return GestureDetector(
      onTap: onTap,
      child: Text(text,
          textAlign: textAlign,
          overflow: overflow == null ? null : overflow,
          maxLines: maxLines == null ? null : maxLines,
          style: TextStyle(
              fontSize: size,
              color: color == null ? Colors.black : color,
              fontFamily: family,
              height: height,
              fontWeight: fontWeight,
              decoration: decoration)),
    );
  }

  //============= bottomSheet ==================================================
  static bottomSheet(Widget widget) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: Get.context!,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.0), topRight: Radius.circular(30.0)),
      ),
      builder: (context) {
        return widget;
      },
    );
  }

  static void showBottomSheet(
      {required BuildContext context,required Widget widget,required double radius}) {
    showModalBottomSheet<void>(
      isScrollControlled: true,
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(radius),
            topRight: Radius.circular(radius)),
      ),
      builder: (BuildContext context) {
        return Padding(
            padding: MediaQuery.of(context).viewInsets, child: widget);
      },
    );
  }

  //============= bottomSheet ==================================================
  static void showDialogs(
      {required Widget widget,
      double radius = 0,
      double elevation = 0,
      Color color = Colors.white,
      bool barrierDismissible = true,
      required BuildContext context}) {
    showDialog(
        context: context,
        barrierDismissible: barrierDismissible,
        builder: (BuildContext context) {
          return Dialog(
            elevation: elevation,
            backgroundColor: color,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius)), //this right here
            child: widget,
          );
        });
  }

  //============= viewImage ====================================================
  static void viewImage({
    required String image,
    double? width,
    height,
    Color colorBorder = Colors.white,
  }) {
    showDialogs(
        barrierDismissible: true,
        widget: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            border: Border.all(width: 3, color: colorBorder),
          ),
          child: cachedNetworkImage(image),
        ), context: Get.context!);
  }

  //============= toast ========================================================
  static toast({
    double radius = 0,
    double height = 100,
    Color color = Colors.white,
    required Widget widget,
  }) {
    showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius)),
          child: Container(
            height: height,
            decoration: BoxDecoration(
                color: color, borderRadius: BorderRadius.circular(radius)),
            child: widget,
          ),
        );
      },
    );
    new Future.delayed(new Duration(seconds: 1), () {
      Navigator.pop(Get.context!); //pop dialog
    });
  }

  //============= dropdownButton ===============================================
  static Widget dropdownButton({
    required List items,
    required ValueChanged<Object?> onChanged,
    required var value,
    String hint = "اكتب هنا نص الــ Hint",
    double width = double.infinity,
    double height = 50,
    double radius = 0,
    Color colorBox = Colors.white,
    Color colorList = Colors.white,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
          color: colorBox, borderRadius: BorderRadius.circular(radius)),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Center(
        child: DropdownButton(
          elevation: 0,
          hint: Text("$hint"),

          // الخط اللي بيظهر تحت DropdownButton
          underline: SizedBox(),
          isExpanded: true,
          // اللي بياخد عرض الصفحة بشكل كام ل
          iconSize: 30,

          dropdownColor: colorList,
          items: items
              .map((e) => DropdownMenuItem(
                    child: Text("$e"),
                    value: e,
                  ))
              .toList(),
          onChanged: onChanged,
          value: value,
        ),
      ),
    );
  }

  static Widget cachedNetworkImage(String image, {double height = 50,double width = 50 }) {
    return CachedNetworkImage(
      imageUrl: "$image",
      fit: BoxFit.fill,
      placeholder: (context, url) => Container(
        width: width,
        height: height,
        child: LoadingIndicator(
          indicatorType: Indicator.ballScale,
        ),
      ),
      errorWidget: (context, url, error) => Center(
        child: Text("لايوجد صورة"),
      ),
    );
  }

  static Widget sliderImage({required double height, List? list}) {
    return Container(
      height: 200,
      width: An.widthQuery(),
      child: CarouselSlider.builder(
        itemCount: list?.length ?? 0,
        itemBuilder: (BuildContext context, int index, int realIndex) {
          return An.imageCached(
              height: height,
              fit: BoxFit.fill,
              radius: 10,
              width: An.widthQuery(),
              image: "url image here");
        },
        options: CarouselOptions(
          autoPlay: list?.length == 1 ? false : true,
          enlargeCenterPage: false,
          viewportFraction: 0.999,
          aspectRatio: 1,
          initialPage: 1,
        ),
      ),
    );
  }

  static Widget formField({
    required TextEditingController controller,
    required TextInputType type,
    ValueChanged<String>? onSubmit,
    ValueChanged<String>? onChanged,
    required FormFieldValidator validator,
    String? labelText,
    String? hintText,
    IconData? prefixIcon,
    IconData? suffixIcon,
    Widget?icon,
    InputBorder? border,
    bool? filled,
    int? maxLength,
    int? maxLines,
    bool obscureText = false,
    Color? fillColor,
    VoidCallback? onTap,
    double radius = 0,
    bool readOnly = false,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: type,
      maxLength: maxLength,
      maxLines: maxLines,
      obscureText: obscureText,
      onTap: onTap,
      readOnly: readOnly,
      decoration: InputDecoration(
        filled: filled,
        fillColor: fillColor,
        border: border == null
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
              )
            : border,
        labelText: labelText == null ? null : "$labelText",
        hintText: hintText == null ? null : "$hintText",
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
        icon: icon,
        suffixIcon: suffixIcon == null ? null : Icon(suffixIcon),
      ),
      validator: validator,
      onFieldSubmitted: onSubmit == null ? null : onSubmit,
      onChanged: onChanged == null ? null : onChanged,
    );
  }

  static BoxShadow shadow({required Color color,required double opacity}) {
    return BoxShadow(
      color: color.withOpacity(opacity),
      spreadRadius: 1,
      blurRadius: 3,
      offset: Offset(0, 3), // changes position of shadow
    );
  }

  static Widget circular() {
    return Center(
        child: GetPlatform.isIOS
            ? CupertinoActivityIndicator()
            : CircularProgressIndicator());
  }

  static String typeFile(String path) {
    var url = path.split('/');
    var type = url.last.split('.').last;
    return type;
  }

  static void launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw "could not launch $url";
    }
  }

  static BoxDecoration boxDecoration({Color? color, double circular = 10}) {
    return BoxDecoration(
        color: color, borderRadius: BorderRadius.circular(circular));
  }

  static void openWhatsapp(
      {required BuildContext context, required String number}) async {
    var whatsapp = "$number";
    var whatsappURlAndroid = "whatsapp://send?phone=" + whatsapp + "";
    var whatAppURLIos = "https://wa.me/$whatsapp?text=${Uri.parse("")}";
    if (Platform.isIOS) {
      // for iOS phone only
      if (await canLaunch(whatAppURLIos)) {
        await launch(whatAppURLIos, forceSafariVC: false);
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: new Text("whatsapp no installed")));
      }
    } else {
      // android , web
      if (await canLaunch(whatsappURlAndroid)) {
        await launch(whatsappURlAndroid);
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: new Text("whatsapp no installed")));
      }
    }

    // اضافة هذا الكود في IOS info.plist
    // رابط الدرس
    //  https://www.dripcoding.com/flutter-open-whatsapp-and-send-text/

    // <key>LSApplicationQueriesSchemes</key>
    // <array>
    // <string>https</string>
    // <string>http</string>
    // </array>
  }

  //========= new ===================
  static Widget imageCached(
      {String? image,
      double height: 80,
      double width: 80,
      BoxFit? fit,
      double radius: 0,
      VoidCallback? onTap}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: height,
          width: width,
          color: Colors.white,
          child: CachedNetworkImage(
            imageUrl: "$image",
            fit: fit,
            placeholder: (context, url) => Container(
              width: 50,
              height: 50,
              child: LoadingIndicator(indicatorType: Indicator.ballScale),
            ),
            errorWidget: (context, url, error) => Center(
              child:
                  Icon(Icons.image, size: 30, color: Colors.blueGrey.shade300),
            ),
          ),
        ),
      ),
    );
  }

  static SliverGridDelegateWithFixedCrossAxisCount gridDelegate(
      {count, ratio, spacingMain, spacingCross}) {
    return SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: count,
      childAspectRatio: ratio,
      mainAxisSpacing: spacingMain,
      crossAxisSpacing: spacingCross,
    );
  }

  static BoxShadow boxShadow({required Color color, double blurRadius = 9}) {
    return BoxShadow(
      color: color,
      spreadRadius: 0,
      blurRadius: blurRadius,
      offset: Offset(0, -3), // changes position of shadow
    );
  }

  static Widget imageCircle(
      { required double size,
     required int minus,
    required  String image,
    required  BuildContext context,
   required   Color colorBorder}) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height: size,
          width: size,
          decoration: BoxDecoration(color: colorBorder, shape: BoxShape.circle),
        ),
        An.imageCached(
          width: size - minus,
          height: size - minus,
          radius: size / 2,
          fit: BoxFit.fill,
          onTap: () => An.viewImage(image: image),
          image: "$image",
        ),
      ],
    );
  }

  static Widget progressIndicator() {
    return Container(
      width: 100,
      height: 100,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: GetPlatform.isIOS
          ? Image.asset("assets/Image/cupertino.gif")
          : Padding(
              padding: const EdgeInsets.all(15),
              child: CircularProgressIndicator(),
            ),
    );
  }
}
