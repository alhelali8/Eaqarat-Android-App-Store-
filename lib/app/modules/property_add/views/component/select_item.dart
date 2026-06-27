import 'package:eaqarat/Helper/Constants.dart';
import 'package:flutter/material.dart';

Widget SelectItem(
    {required String title,
    required List<String> items,
    required ValueChanged<String> onSelected,
    required String selectedItem,
    bool isSpacer = false}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 60,
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (isSpacer) Spacer() else sizedBoxw10(),
            ...items
                .map((e) => InkWell(
                      onTap: () => onSelected(e),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Container(
                          width: 50,
                          decoration: BoxDecoration(
                            color: selectedItem == e
                                ? Colors.blue
                                : Colors.transparent,
                            border: Border.all(
                              color:
                                  selectedItem == e ? Colors.blue : Colors.grey,
                            ),
                            borderRadius: BorderRadius.circular(0),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: Container(
                                width: 120,
                                child: Center(
                                  child: Text(
                                    e,
                                    style: TextStyle(
                                      color: selectedItem == e
                                          ? Colors.white
                                          : Colors.grey,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ],
        )
      ],
    ),
  );
}