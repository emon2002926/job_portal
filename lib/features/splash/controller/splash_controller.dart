import 'dart:async';

import 'package:get/get.dart';
import '../../../core/constants/storage_service.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _startTimer();
  }
  // Start the timer to simulate splash screen delay
  void _startTimer() {
    Timer(const Duration(seconds: 3), () {


      if (StorageService.hasToken) {
        // logged in
        // Get.offNamed(AppRoutes.citySelection);
        //
        // if(StorageService.hasDrivingLicense ==true){
        //   // Get.offNamed(AppRoutes.citySelection);
        //   if(StorageService.isLocationEnabled == true){
        //     Get.offNamed(AppRoutes.requestLocationPermission);
        //   }else{
        //     Get.offNamed(AppRoutes.requestLocationPermission);
        //
        //   }
        //
        // }else{
        //   Get.offNamed(AppRoutes.riderRegulations);
        // }


        // Get.offNamed(AppRoutes.citySelection);
        Get.offNamed(AppRoutes.homePage);

      }else{
        // Get.offNamed(AppRoutes.homePage);
        Get.offNamed(AppRoutes.login);
      }
    });
  }

}