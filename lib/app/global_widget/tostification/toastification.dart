import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';

class Tostification {
  static String _info(ToastificationType toastificationType) {
    if(toastificationType == ToastificationType.info) {
      return "toastification/info".tr;
    } else if(toastificationType == ToastificationType.error) {
      return "toastification/error".tr;
    } else {
      return "toastification/success".tr;
    }
  }

  static IconData _getIcon(ToastificationType toastificationType) {
    if(toastificationType == ToastificationType.info) {
      return Icons.info_outline;
    } else if(toastificationType == ToastificationType.error) {
      return Icons.error;
    } else {
      return Icons.check;
    }
  }

  static Color _getPrimaryColor(ToastificationType toastificationType) {
    if(toastificationType == ToastificationType.info) {
      return infoColor;
    } else if(toastificationType == ToastificationType.error) {
      return errorColor;
    } else {
      return successColor;
    }
  }

  static tostification(BuildContext context, {
      String? info,
      required ToastificationType toastificationType,
      required String descriptionText}) {
    return toastification.show(
      context: context,
      type: toastificationType,
      style: ToastificationStyle.flatColored,
      autoCloseDuration: const Duration(seconds: 5),
      title: Text((info != null && info.isNotEmpty) ? info : _info(toastificationType),
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)
      ),
      description: RichText(text: TextSpan(
          text: descriptionText,
          style: TextStyle(color: Colors.black))),
      alignment: Alignment.topRight,
      direction: TextDirection.ltr,
      animationDuration: const Duration(milliseconds: 300),
      icon: Icon(_getIcon(toastificationType), color: _getPrimaryColor(toastificationType)),
      showIcon: true,
      primaryColor: _getPrimaryColor(toastificationType),
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(
          color: Color(0x07000000),
          blurRadius: 16,
          offset: Offset(0, 16),
          spreadRadius: 0,
        )
      ],
      closeOnClick: false,
      pauseOnHover: true,
      dragToClose: true,
      applyBlurEffect: true,
      closeButton: ToastCloseButton(
        showType: CloseButtonShowType.onHover,
        buttonBuilder: (context, onClose) {
          return OutlinedButton.icon(
            onPressed: onClose,
            icon: const Icon(Icons.close, size: 20),
            label: const Text('Close'),
          );
        },
      ),
    );
  }
}