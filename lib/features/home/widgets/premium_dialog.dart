// Tambahkan helper dialog (bisa di file yang sama)
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lestari_toko/util/dimensions.dart';
import 'package:lestari_toko/util/styles.dart';

void showPremiumDialog(BuildContext context) {
  Get.dialog(
    Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
      ),
      child: Padding(
        padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Butuh Premium',
              style: robotoBold,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Fitur laporan hanya tersedia untuk pengguna Premium.',
              style: robotoRegular,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Get.back(),
                    child: const Text('Tutup', style: robotoBold),
                  ),
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () =>
                        Get.back(), // cukup dialog saja sesuai permintaan
                    child: const Text('Mengerti'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
    barrierDismissible: true,
  );
}
