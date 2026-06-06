import 'package:flutter/material.dart';
import 'package:lestari_toko/util/dimensions.dart';
import 'package:lestari_toko/util/styles.dart';

class CountWidget extends StatelessWidget {
  final String title;
  final int? count;
  const CountWidget({super.key, required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
        decoration: BoxDecoration(
          color: const Color(0xffF5F5FF),
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        ),
        child: Column(
          children: [
            Text(
              count.toString(),
              style: robotoMedium.copyWith(
                fontSize: Dimensions.fontSizeExtraLarge,
              ),
            ),
            const SizedBox(height: Dimensions.paddingSizeExtraSmall),

            Text(
              title,
              style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall),
            ),
          ],
        ),
      ),
    );
  }
}
