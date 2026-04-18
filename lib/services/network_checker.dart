
import 'package:connectivity_plus/connectivity_plus.dart';

import '../utils/functions.dart';


class NetworkChecker {

  static Future<bool> get isConnected async {
    print('its hitting');
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.none) {
      return false;
    }
    return true;
  }

  static Future<bool> checkAndShowNoInternet() async {
    if (!await isConnected) {
      snackBar('No Internet', 'Please check your internet connection and try again.');
      return false;
    }
    return true;
  }
}
