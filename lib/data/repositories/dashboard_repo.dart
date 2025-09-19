import 'package:get/get.dart';

import '../../services/constants.dart';
import '../api/api_client.dart';

class DashboardRepo {
  final ApiClient apiClient;
  DashboardRepo({required this.apiClient});

  ///
  Future<Response> getTripCount() async =>
      await apiClient.getData(AppConstants.tripCountUri);

  ///
  Future<Response> getSixRestaurantList() async =>
      await apiClient.getData(AppConstants.sixResturantListUri);
}
