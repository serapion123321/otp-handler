import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Snackbar {
  static failed({required String title, required String message, bool? isIcon = true, bool? isTitleText = true, Color? color}) {
    Get.rawSnackbar(
      icon: isIcon == true ? Container(
        margin: EdgeInsets.only(left: 12),
        child: Image.asset(
          "assets/images/ic_alert_circle.png",
          color: Colors.white,
          width: 24,
          height: 24,
        ),
      ) : null,
      shouldIconPulse: true,
      borderRadius: 0,
      backgroundColor: color ?? Colors.redAccent.shade100,
      boxShadows: [
        BoxShadow(
            color: color == null ? Colors.redAccent.shade100.withOpacity(0.24) : color.withOpacity(0.24) ,
            blurRadius: 24,
            offset: Offset(0, 8)
        )
      ],
      titleText: isTitleText == true ? Container(
        margin: EdgeInsets.only(left: 8),
        child: Text(
            title,
            style: TextStyle(
                height: 1,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16
            )
        ),
      ) : null,
      messageText: Container(
        margin: EdgeInsets.only(left: isTitleText == true ? 8 : 0),
        alignment: Alignment.topLeft,
        child: Text(
          message,
          style: TextStyle(
              color: Colors.white.withOpacity(0.88),
              fontSize: 12,
              fontWeight: FontWeight.w500
          ),
          maxLines: 2,
          overflow: TextOverflow.clip,
        ),
      ),
      padding: EdgeInsets.only(top: 16, bottom: 16, right: 14),
      margin: EdgeInsets.all(0),
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}