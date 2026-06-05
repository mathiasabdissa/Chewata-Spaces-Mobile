
 
import 'package:dio/dio.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:play_ora/services/api_service.dart';


class HomeRepo {
  ApiService apiService = Get.put(ApiService());


 
  // Returns the list of categories directly
  Future<List<dynamic>> getAllCategories() async {
    final res = await apiService.callApiWithMapForList(
      api: 'categories',
      requestType: 'Get',
      mapData: {},
    );

    return res ?? [];
  }
  Future<List<dynamic>> getAllPopularGrounds() async {
    final res = await apiService.callApiWithMapForList(
      api: 'grounds/popular',
      requestType: 'Get',
      mapData: {},
    );

    return res ?? [];
  }

  Future<List<dynamic>> getAllCourts() async {
    final res = await apiService.callApiWithMapForList(
      api: 'courts',
      requestType: 'Get',
      mapData: {},
    );

    return res ?? [];
  }

    Future<Map<String, dynamic>> getGroundDetails(String groundId) async {
    final res = await apiService.callApiWithMap(
      api: 'ground-details?ground_id=$groundId',
      requestType: 'Get',
      mapData: {},
    );

    return res  ?? {};
  }
  Future<List<dynamic>> getNearByGrounds({required double latitude, required double longitude}) async {
    final res = await apiService.callApiWithMapForList(
      api: 'grounds/nearby?latitude=$latitude&longitude=$longitude&radius=1',
      requestType: 'Get',
      mapData: {},
    );

    return res ?? [];
  }

}
