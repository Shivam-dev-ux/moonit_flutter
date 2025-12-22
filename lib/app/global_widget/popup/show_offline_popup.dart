import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:moonit/app/global_widget/buttons/mi_elevated_button.dart';
import 'package:moonit/app/library/system_settings/system_settings.dart';
import 'package:moonit/app/theams/app_colors.dart';

class ShowOfflinePopup extends StatelessWidget {
  final bool showOfflineMode;

  ShowOfflinePopup({
    this.showOfflineMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _buildChild(context));
  }

  _buildChild(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          SvgPicture.asset(
            "images/internet-down-image.svg",
            height: 200,
          ),
          const SizedBox(height: 20),
          Text(
            'offline_title'.tr,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Text(
            'offline_msg'.tr,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          MIElevatedButton(
            color: errorColor,
            minWidth: double.infinity,
            child: Text(
              'retry'.tr,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: appbarTextColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 16),
            ),
            onPressed: () => SystemSettings.dataRoaming(),
          ),
        ],
      ),
    )
  );
}
