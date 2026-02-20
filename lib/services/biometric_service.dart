import 'package:local_auth/local_auth.dart';
import 'package:flutter/services.dart';
import 'package:local_auth_android/local_auth_android.dart';
import 'package:local_auth_darwin/local_auth_darwin.dart';

class BiometricService {
  final LocalAuthentication auth = LocalAuthentication();

  Future<bool> authenticate() async {
    try{
      // 1. Check if the device has biometric hardware
      final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;
      final bool isDeviceSupport = await auth.isDeviceSupported();

      if(!canAuthenticateWithBiometrics || !isDeviceSupport){
        return false;
      }

      // 2. Start the authentication prompt
      return await auth.authenticate(
        localizedReason: 'Please authenticate to log in',
        authMessages: const <AuthMessages>[
          AndroidAuthMessages(
            signInTitle: 'Oops! Biometric authentication required!',
            cancelButton: 'No thanks'
          ),
          IOSAuthMessages(cancelButton: 'No thanks'),
        ],
        biometricOnly: true, // Prevents fallback to PIN/Passcode
      );
    }on PlatformException catch (e){
      print("Error during biometric auth: $e");
      return false;
    }
  }
}