import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/home/model/all_categories_model.dart';
import 'package:play_ora/lib/home/model/ground_detail.dart';
import 'package:play_ora/lib/home/model/nearBy_ground_model.dart';
 
import 'package:play_ora/lib/home/model/popular_ground_model.dart';
import 'package:play_ora/lib/home/model/court_model.dart';
 
import 'package:play_ora/lib/home/repo/repo.dart';
import 'package:play_ora/widgets/football_loading_overlay.dart';

class HomeController extends GetxController {
  final HomeRepo _homeRepo = HomeRepo();  
  RxList<AllCategoryModel> categoriesList = RxList<AllCategoryModel>([]);
  RxList<PopularGroundsModel> popularGroundsList = RxList<PopularGroundsModel>([]);
  RxList<NearbyGroundModel> nearByGroundsList = RxList<NearbyGroundModel>([]);
  RxList<CourtModel> courtsList = RxList<CourtModel>([]);
  final Rxn<AllCategoryModel> selectedHomeCategory = Rxn<AllCategoryModel>();

  Rx<GroundDetailModel> groundDetailsList = Rx<GroundDetailModel>(GroundDetailModel());

  // Default coordinates (used as fallback)
  final double _defaultLat = 31.4014314;
  final double _defaultLong = 73.1020369;

Future<void> getAllCategories() async {
  try {
    FootballLoadingOverlay.show();

    final List<dynamic> res = await _homeRepo.getAllCategories();

    categoriesList.value = res
        .asMap()
        .entries
        .map((entry) => AllCategoryModel.fromJson(entry.value, entry.key))
        .toList();

    print('Categories loaded: ${categoriesList.length}');
  } catch (e) {
    categoriesList.clear();
    print("Error in getAllCategories: $e");
  } finally {
    FootballLoadingOverlay.hide();
  }
}


Future<void> getAllPopularGrounds() async {
  try {
    FootballLoadingOverlay.show();

    final List<dynamic> res = await _homeRepo.getAllPopularGrounds();
    popularGroundsList.value = res
        .asMap()
        .entries
        .map((entry) => PopularGroundsModel.fromJson(entry.value))
        .toList();

    print('Popular grounds loaded: ${popularGroundsList.length}');
  } catch (e) {
    popularGroundsList.clear();
    print("Error in getAllPopularGrounds: $e");
  } finally {
    FootballLoadingOverlay.hide();
  }
}
       

 Future<void> getNearByGrounds() async {
  try {
    FootballLoadingOverlay.show();

    final Position? position = await _getCurrentLocation();
    
    final double lat = position?.latitude ?? _defaultLat;
    final double long = position?.longitude ?? _defaultLong;

    print('Fetching grounds for Lat: $lat, Long: $long');

    final List<dynamic> res = await _homeRepo.getNearByGrounds(
      latitude: lat,
      longitude: long,
    );
    
    nearByGroundsList.value = res
        .asMap()
        .entries
        .map((entry) => NearbyGroundModel.fromJson(entry.value))
        .toList();

    print('Near by grounds loaded: ${nearByGroundsList.length}');
  } catch (e) {
    nearByGroundsList.clear();
    print("Error in getNearByGrounds: $e");
  } finally {
    FootballLoadingOverlay.hide();
  }
}      

  Future<Position?> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    try {
      // Test if location services are enabled.
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print('Location services are disabled.');
        return null;
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          print('Location permissions are denied');
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        print('Location permissions are permanently denied.');
        return null;
      }

      // When we reach here, permissions are granted and we can
      // continue accessing the position of the device.
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      print('Error getting current location: $e');
      return null;
    }
  }
  

 Future<void> getGroundDetails(String groundId) async {
  try {
    FootballLoadingOverlay.show();

    var res = await _homeRepo.getGroundDetails(groundId);
    groundDetailsList.value = res.isNotEmpty ? GroundDetailModel.fromJson(res) : GroundDetailModel();
       

  } catch (e) {
  
    print("Error in ground detail: $e");
  } finally {
    FootballLoadingOverlay.hide();
  }
}  


  Future<void> getAllCourts() async {
    try {
      FootballLoadingOverlay.show();

      final List<dynamic> res = await _homeRepo.getAllCourts();
      courtsList.value = res
          .asMap()
          .entries
          .map((entry) => CourtModel.fromJson(entry.value))
          .toList();

      print('Courts loaded: ${courtsList.length}');
    } catch (e) {
      courtsList.clear();
      print("Error in getAllCourts: $e");
    } finally {
      FootballLoadingOverlay.hide();
    }
  }


@override
void onReady() {
  super.onReady();
  getAllCategories();
  getAllPopularGrounds();
  getNearByGrounds();
  getAllCourts();
}

 }
