import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';

OfferCard({
  required imageurl,
  required realStausName,
  required realStaustime,
  required realStausPrice,
  required realStaustollatCount,
  required realStausBadCount,
  required realStausAddress,
  bool isFeatured = false,
  required VoidCallback onTap,
  required bool isFavorite,
  required VoidCallback? onFavoriteClick,
}) {
  return InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Card(
        elevation: 2,
        shadowColor: isFeatured ? Colors.yellow : Colors.blue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //   sizedBoxw10(),
              Padding(
                padding: const EdgeInsets.only(right: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      realStausName,
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      realStaustime,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    Row(
                      children: [
                        if (isFeatured) Image.asset('assets/image/medal.png'),
                        sizedBoxw5(),
                        Text(realStausPrice),
                        sizedBoxw5(),
                        Text('ريال'),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Row(
                            children: [
                              Image.asset('assets/image/toallit.png'),
                              sizedBoxw5(),
                              Text(
                                realStaustollatCount,
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                          sizedBoxw5(),
                          Row(
                            children: [
                              Image.asset('assets/image/slumber.png'),
                              sizedBoxw5(),
                              Text(
                                realStausBadCount,
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Text(realStausAddress),
                  ],
                ),
              ),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                      onPressed: onFavoriteClick,
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: Color(0xffCE950D),
                      )),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: CachedNetworkImage(
                      imageUrl: imageurl,
                      fit: BoxFit.fill,
                      height: 150,
                      width: 150,
                      placeholder: (context, url) => SizedBox(
                        height: 150,
                        width: 150,
                      ),
                      errorWidget: (context, url, error) => SizedBox(
                        height: 150,
                        width: 150,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
