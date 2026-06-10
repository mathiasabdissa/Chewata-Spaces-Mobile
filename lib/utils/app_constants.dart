import 'dart:io';

class AppConstants {

  static String get serverUrl => Platform.isAndroid ? 'http://127.0.0.1:8000' : 'http://127.0.0.1:8000';
 
  static const String accessToken = 'accessToken';
  static const String password = 'userPassword';
  static const String userId = 'userId';
  static const String propertyId = 'propertyId';
  static const String userRoles = 'userRoles';
  static const String isLoggedIn = 'isLoggedIn';
  static const String onBoarded = 'onBoarded';
  static const String appVersion = '1.0.0+9';
  static const String iosVersion = '1.0.0+1';
  //SharedPref Constants
  static const String cnic = 'CNIC';
  static const String phoneNumber = 'phoneNumber';
  static const String isWaiting = 'isWaiting';
  static const String remoteMessage = 'remoteMessage';
  // Must match the SAME Stripe account as STRIPE_SECRET_KEY passed via --dart-define
  // Get it from: https://dashboard.stripe.com/test/apikeys
  static const String stripePublishableKey = String.fromEnvironment(
    'pk_test_51Ptqz0Rr0sWEgXePv3xQ9eUZEtNXcX4Ba0zkOETxbUDXDWqbNW8dpc4rg4liJKGActdfwptmfXYRXVByxsgpvSHx00atkCHEAy',
    defaultValue: 'pk_test_51Ptqz0Rr0sWEgXePv3xQ9eUZEtNXcX4Ba0zkOETxbUDXDWqbNW8dpc4rg4liJKGActdfwptmfXYRXVByxsgpvSHx00atkCHEAy',
  );

  static String getProfileImagePath(String profileImage) {
    return 'assets/images/$profileImage';
  }
}
