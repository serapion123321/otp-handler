import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class OTPLoadingDialog extends StatelessWidget {
  const OTPLoadingDialog({
    super.key,
    required this.title,
    required this.message,
  });
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8)
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 24),
                  child: SpinKitThreeBounce(
                    color: Colors.redAccent.shade100,
                    size: 40,
                  )
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      decoration: TextDecoration.none,
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Poppins",
                      fontSize: 20
                    ),
                  ),
                ),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    decoration: TextDecoration.none,
                    color: Colors.black54,
                    fontFamily: "Poppins",
                    fontWeight: FontWeight.normal,
                    fontSize: 14
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}