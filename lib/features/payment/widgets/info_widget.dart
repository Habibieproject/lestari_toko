import 'package:flutter/material.dart';
import 'package:lestari_toko/util/dimensions.dart';
import 'package:lestari_toko/util/styles.dart';

class InfoWidget extends StatelessWidget {
  final String icon;
  final String title;
  final String? data;
  const InfoWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          icon,
          height: 20,
          width: 20,
          color: Theme.of(context).hintColor,
        ),
        const SizedBox(width: Dimensions.paddingSizeSmall),

        Text(
          '$title:',
          style: robotoRegular.copyWith(
            fontSize: Dimensions.fontSizeLarge,
            color: Theme.of(context).hintColor,
          ),
        ),
        const SizedBox(width: Dimensions.paddingSizeSmall),

        Flexible(
          child: Text(
            data ?? '',
            style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge),
          ),
        ),
      ],
    );
  }
}
