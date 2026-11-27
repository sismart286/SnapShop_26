import 'package:flutter/material.dart';
import 'package:snapshop/Config/Colors.dart';
import 'package:snapshop/Controllers/CustomerCareController.dart';

Widget ChatBubble(
  BuildContext context,
  CustomerCareController customerCareController,
  int index,
) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.75,
              ),
              padding: EdgeInsets.only(right: 10, left: 10, top: 2, bottom: 2),
              decoration: BoxDecoration(
                color: primaryDeepGreen,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(0),
                ),
              ),
              child: Text(
                customerCareController.customerCareMsgList[index],
                style: TextStyle(
                  color: white,
                  fontFamily: "Outfit",
                  fontSize: 16,
                ),
              ),
            ),
            Text(
              "6:55 PM",
              style: TextStyle(
                color: midBlack,
                fontFamily: "Outfit",
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
