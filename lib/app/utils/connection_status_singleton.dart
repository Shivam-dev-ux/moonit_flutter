import 'dart:async'; //For StreamController/Stream
import 'dart:io'; //InternetAddress utility

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moonit/app/global_widget/popup/show_offline_popup.dart';
import 'package:moonit/app/utils/user_permission.dart';

import '../routes/app_pages.dart';

class ConnectionStatusSingleton {
  ConnectionStatusSingleton._internal();

  static final ConnectionStatusSingleton _instance =
  ConnectionStatusSingleton._internal();

  static ConnectionStatusSingleton get instance => _instance;
  final userPermissionSingleton = UserPermissionsSingleton.instance;

  bool hasConnection = false;
  bool isInitial = true;

  Connectivity connectivity = Connectivity();

  StreamController controller = StreamController.broadcast();

  Stream get myStream => controller.stream;

  bool isDialogOpen = false;

  void showOfflinePopup() async {
    if (!hasConnection && !isDialogOpen) {
      isDialogOpen = true;
      showDialog(
        context: Get.context!,
        barrierDismissible: false,
        builder: (context) => WillPopScope(
          onWillPop: () async => false,
          child: Get.currentRoute != Routes.LOGIN
              ? ShowOfflinePopup(showOfflineMode: true)
              : ShowOfflinePopup(),
        ),
      ).then((value) => isDialogOpen = false);
    }
  }

  void initialize() async {
    var result = await connectivity.checkConnectivity();
    _checkStatus(result);
    controller.sink.add(hasConnection);
    connectivity.onConnectivityChanged.listen((result) {
      _checkStatus(result);
    });
  }

  Future<bool> getConnectionStatus() async {
    return _checkStatus(await connectivity.checkConnectivity());
  }

  Future<bool> _checkStatus(List<ConnectivityResult> result) async {
    if (result == ConnectivityResult.none) {
      hasConnection = false;
      controller.sink.add(hasConnection);
      showOfflinePopup();
      return hasConnection;
    }

    bool previousConnection = hasConnection;
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        hasConnection = true;
      } else
        hasConnection = false;
    } on SocketException catch (_) {
      hasConnection = false;
    }
    if (previousConnection != hasConnection || isInitial) {
      isInitial = false;
      controller.sink.add(hasConnection);
      showOfflinePopup();
    }
    return hasConnection;
  }

  void disposeStream() => controller.close();
}
