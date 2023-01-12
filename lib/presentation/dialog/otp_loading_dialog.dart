import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class OTPLoadingDialog extends StatelessWidget {
  const OTPLoadingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Dialog(
        elevation: 0,
        backgroundColor: Colors.transparent,
        child: Container(
          width: 328,
          height: 328,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, .24),
                offset: Offset(0, 4),
                blurRadius: 8,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 24),
                padding: const EdgeInsets.all(0),
                child: Lottie.asset(
                  "assets/animations/animate_otp.json",
                  reverse: false,
                  repeat: true,
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
              const Text(
                "Tunggu Sebentar",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 20
                ),
              ),
              const Text(
                "Sedang meminta kode OTP",
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 14
                ),
              ),
            ],
          ),
        )
      ),
    );
  }
}