import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:lestari_toko/common/widgets/custom_snackbar_widget.dart';
import 'package:lestari_toko/features/chat/domain/models/message_model.dart';
import 'package:lestari_toko/features/splash/controllers/splash_controller.dart';
import 'package:lestari_toko/helper/pdf_download_helper.dart';
import 'package:lestari_toko/util/app_constants.dart';
import 'package:lestari_toko/util/dimensions.dart';
import 'package:lestari_toko/util/images.dart';
import 'package:lestari_toko/util/styles.dart';
import 'package:path/path.dart' as p;

class PdfViewWidget extends StatelessWidget {
  final Message currentMessage;
  final bool isRightMessage;
  const PdfViewWidget({
    super.key,
    required this.currentMessage,
    required this.isRightMessage,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: currentMessage.filesFullUrl!.length,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            border: Border.all(color: Theme.of(context).hintColor, width: 0.3),
            color: Theme.of(context).cardColor,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: Dimensions.paddingSizeExtraSmall,
            vertical: Dimensions.paddingSizeSmall,
          ),
          margin: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
          child: InkWell(
            onTap: () {
              downloadPdf(currentMessage.filesFullUrl![index]);
            },
            child: Center(
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                    Image.asset(Images.fileIcon, height: 30, width: 30),
                    const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                    Expanded(
                      child: Text(
                        '${'attachment'.tr} ${index + 1}.pdf',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: robotoBold.copyWith(
                          fontSize: Dimensions.fontSizeDefault,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> downloadPdf(String url) async {
    try {
      final uri = Uri.parse(url);

      final response = await http.get(uri);
      if (response.statusCode != 200 || response.bodyBytes.isEmpty) {
        showCustomSnackBar('download_failed'.tr);
        return;
      }

      final businessName =
          Get.find<SplashController>().configModel?.businessName ??
          AppConstants.appName;

      final Directory directory = await PdfDownloadHelper.getProjectDirectory(
        businessName,
      );

      const fileExtension = 'pdf';
      final fileName = generateUniqueFileName(fileExtension);
      final filePath = p.join(directory.path, fileName);

      final file = File(filePath);
      await file.writeAsBytes(response.bodyBytes, flush: true);

      showCustomSnackBar(
        '${'download_complete_file_saved_at'.tr} $filePath',
        isError: false,
      );

      // optional open:
      // await OpenFilex.open(filePath);
    } catch (_) {
      showCustomSnackBar('download_failed'.tr);
    }
  }

  String generateUniqueFileName(String fileExtension) {
    String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    return 'File_$timestamp.$fileExtension';
  }
}
