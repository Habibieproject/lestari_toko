import 'package:get/get.dart';
import 'package:lestari_toko/common/widgets/custom_snackbar_widget.dart';
import 'package:lestari_toko/features/auth/controllers/auth_controller.dart';
import 'package:lestari_toko/helper/route_helper.dart';

class ApiChecker {
  static void checkApi(Response response) {
    if (response.statusCode == 401) {
      Get.find<AuthController>().clearSharedData();
      Get.offAllNamed(RouteHelper.getSignInRoute());
    } else {
      showCustomSnackBar(response.statusText);
    }
  }
}
