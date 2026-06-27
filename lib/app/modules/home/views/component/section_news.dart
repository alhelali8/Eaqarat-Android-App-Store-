import 'dart:async';
import 'dart:developer';

import 'package:eaqarat/Helper/Constants.dart';
import 'package:eaqarat/Helper/WidgetShareApp/WidgetShareApp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math';

SectionNews({required List<String> newsList}) {
  var news = ''.obs;

  if (newsList.length > 0) {
    news.value = newsList.first;
    Timer.periodic(Duration(milliseconds: 5000), (Timer timer) {
      news.value = newsList.elementAt(Random().nextInt(newsList.length));
    });
  }

  return Obx(() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Container(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: An.text('عاجل', color: Colors.red),
                ),
              ),
              sizedBoxw10(),
              Container(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: An.text(news.value, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  });
}
