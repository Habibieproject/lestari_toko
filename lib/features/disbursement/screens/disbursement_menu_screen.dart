import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lestari_toko/common/widgets/custom_app_bar_widget.dart';
import 'package:lestari_toko/features/disbursement/widgets/sub_menu_card_widget.dart';
import 'package:lestari_toko/helper/route_helper.dart';
import 'package:lestari_toko/util/dimensions.dart';
import 'package:lestari_toko/util/images.dart';

class DisbursementMenuScreen extends StatelessWidget {
  const DisbursementMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(title: 'disbursement'.tr),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
          child: Column(
            children: [
              SubMenuCardWidget(
                title: 'view_disbursement_history'.tr,
                image: Images.disbursementIcon,
                route: () => Get.toNamed(RouteHelper.getDisbursementRoute()),
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),

              SubMenuCardWidget(
                title: 'disbursement_method_setup'.tr,
                image: Images.transactionIcon,
                route: () => Get.toNamed(RouteHelper.getWithdrawMethodRoute()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
