import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/home/views/court_details_screen.dart';
import 'package:play_ora/lib/home/views/ground_deatils_screen.dart';

class DeepLinkService extends GetxService {
  final _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;

  Future<DeepLinkService> init() async {
    // Handle cold start (initial link)
    try {
      final initialUri = await _appLinks.getInitialLink();
      if (initialUri != null) {
        _handleDeepLink(initialUri);
      }
    } catch (e) {
      print('Error getting initial deep link: $e');
    }

    // Handle hot start (incoming links while running)
    _linkSubscription = _appLinks.uriLinkStream.listen(
      (uri) {
        _handleDeepLink(uri);
      },
      onError: (err) {
        print('Error listening to deep links: $err');
      },
    );

    return this;
  }

  void _handleDeepLink(Uri uri) {
    print('Handling deep link: $uri');
    final String host = uri.host;
    final String path = uri.path;

    // Supports: playora://ground?id=X or playora://ground/X
    // and playora://court?groundId=X&courtId=Y or playora://court/X/Y
    if (host == 'ground' || path.contains('ground')) {
      String? groundId = uri.queryParameters['id'];
      if (groundId == null && uri.pathSegments.isNotEmpty) {
        groundId = uri.pathSegments.last;
      }
      if (groundId != null && groundId.isNotEmpty) {
        Get.to(() => GroundDetailsScreen(groundId: groundId!));
      }
    } else if (host == 'court' || path.contains('court')) {
      String? groundId = uri.queryParameters['groundId'];
      String? courtId = uri.queryParameters['courtId'];
      if ((groundId == null || courtId == null) && uri.pathSegments.length >= 2) {
        groundId = uri.pathSegments[uri.pathSegments.length - 2];
        courtId = uri.pathSegments.last;
      }
      if (groundId != null && courtId != null && groundId.isNotEmpty && courtId.isNotEmpty) {
        Get.to(() => CourtDetailsScreen(groundId: groundId!, courtId: courtId!));
      }
    }
  }

  @override
  void onClose() {
    _linkSubscription?.cancel();
    super.onClose();
  }
}
