import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lestari_toko/common/widgets/custom_snackbar_widget.dart';
import 'package:lestari_toko/features/splash/controllers/splash_controller.dart';
import 'package:lestari_toko/helper/date_converter_helper.dart';
import 'package:lestari_toko/util/dimensions.dart';
import 'package:lestari_toko/util/styles.dart';

class CustomTimePickerWidget extends StatefulWidget {
  final String title;
  final String? time;
  final bool isStart;
  final Function(String?) onTimeChanged;
  const CustomTimePickerWidget({
    super.key,
    required this.title,
    required this.isStart,
    required this.time,
    required this.onTimeChanged,
  });

  @override
  State<CustomTimePickerWidget> createState() => _CustomTimePickerWidgetState();
}

class _CustomTimePickerWidgetState extends State<CustomTimePickerWidget> {
  String? _myTime;
  static const int _minMinutes = 8 * 60; // 08:00
  static const int _maxMinutes = 22 * 60; // 22:00
  @override
  void initState() {
    super.initState();

    // ===== Default ke 08:00 (start) atau 22:00 (end) kalau belum ada nilai =====
    if (widget.time == null || widget.time!.trim().isEmpty) {
      final hour = widget.isStart ? 8 : 22;
      _myTime = DateConverter.convertTimeToTime(
        DateTime(DateTime.now().year, 1, 1, hour, 0),
      );
      // push balik ke parent biar state sumber ikut ke-update
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onTimeChanged(_myTime);
      });
    } else {
      _myTime = widget.time;
    }
  }

  int _toMinutes(TimeOfDay t) => t.hour * 60 + t.minute;

  TimeOfDay _parseToTimeOfDay(String? s) {
    // fallback: sekarang
    if (s == null || s.isEmpty) return TimeOfDay.now();
    // Kalau ada util parse, pakai. Kalau tidak, coba parse "HH:mm" sederhana.
    final match = RegExp(r'^\s*(\d{1,2}):(\d{2})').firstMatch(s);
    if (match != null) {
      final h = int.tryParse(match.group(1)!) ?? DateTime.now().hour;
      final m = int.tryParse(match.group(2)!) ?? 0;
      return TimeOfDay(hour: h.clamp(0, 23), minute: m.clamp(0, 59));
    }
    return TimeOfDay.now();
  }

  // Clamp ke 08:00–22:00
  TimeOfDay _clamp(TimeOfDay t) {
    final v = _toMinutes(t);
    if (v < _minMinutes) return const TimeOfDay(hour: 8, minute: 0);
    if (v > _maxMinutes) return const TimeOfDay(hour: 22, minute: 0);
    return t;
  }

  @override
  Widget build(BuildContext context) {
    final currentInitial = _parseToTimeOfDay(_myTime);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () async {
            // TimeOfDay? time = await showTimePicker(
            //   context: context,
            //   initialTime: TimeOfDay(
            //       hour: DateTime.now().hour, minute: DateTime.now().minute),
            //   builder: (BuildContext context, Widget? child) {
            //     return MediaQuery(
            //       data: MediaQuery.of(context).copyWith(
            //         alwaysUse24HourFormat:
            //             Get.find<SplashController>().configModel!.timeformat ==
            //                 '24',
            //       ),
            //       child: child!,
            //     );
            //   },
            // );
            // if (time != null) {
            //   setState(() {
            //     _myTime = DateConverter.convertTimeToTime(
            //         DateTime(DateTime.now().year, 1, 1, time.hour, time.minute));
            //   });
            //   widget.onTimeChanged(_myTime);
            // }
            final time = await showTimePicker(
              context: context,
              initialTime: currentInitial, // pakai nilai sekarang
              builder: (BuildContext context, Widget? child) {
                return MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    alwaysUse24HourFormat:
                        Get.find<SplashController>().configModel!.timeformat ==
                        '24',
                  ),
                  child: child!,
                );
              },
            );

            if (time != null) {
              final clamped = _clamp(time);
              // Info user kalau di-clamp
              if (_toMinutes(time) != _toMinutes(clamped)) {
                showCustomSnackBar('Waktu dibatasi 08:00–22:00');
              }
              setState(() {
                _myTime = DateConverter.convertTimeToTime(
                  DateTime(
                    DateTime.now().year,
                    1,
                    1,
                    clamped.hour,
                    clamped.minute,
                  ),
                );
              });
              widget.onTimeChanged(_myTime);
            }
          },
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                  border: Border.all(
                    color: Theme.of(context).hintColor,
                    width: 0.5,
                  ),
                ),
                padding: const EdgeInsets.only(
                  left: Dimensions.paddingSizeDefault,
                  right: Dimensions.paddingSizeSmall,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _myTime != null
                            ? DateConverter.convertStringTimeToTime(_myTime!)
                            : ' - -  : - - ${'min'.tr}',
                        style: robotoRegular.copyWith(
                          color: _myTime != null
                              ? Theme.of(context).textTheme.bodyLarge?.color
                              : Theme.of(context).hintColor,
                          fontSize: Dimensions.fontSizeDefault,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.access_time_filled,
                      size: 20,
                      color: Theme.of(context).primaryColor,
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 10,
                top: -15,
                child: Container(
                  decoration: BoxDecoration(color: Theme.of(context).cardColor),
                  padding: const EdgeInsets.all(5),
                  child: Text(
                    widget.title,
                    style: robotoRegular.copyWith(
                      color: Theme.of(context).hintColor,
                      fontSize: Dimensions.fontSizeSmall,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
