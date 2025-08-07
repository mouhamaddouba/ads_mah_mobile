import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

abstract class AppNetworkUtils {
  Future<bool> get isConnected;
}

class AppNetworkUtilsImpl implements AppNetworkUtils {
  static final instance = AppNetworkUtilsImpl._();

  AppNetworkUtilsImpl._();

  @override
  Future<bool> get isConnected {
    return NetworkConnectivity.instance.isConnected();
  }
}

class NetworkConnectivity {
  // TODO: Make this domain related to backend
  static const _lookupDomain = 'example.com';

  static final _instance = NetworkConnectivity._();
  final _networkConnectivity = Connectivity();
  final _controller = StreamController.broadcast();

  static NetworkConnectivity get instance => _instance;

  Stream get myStream => _controller.stream;

  NetworkConnectivity._();

  void initialise() async {
    final result = await _networkConnectivity.checkConnectivity();

    _checkStatus(result);

    _networkConnectivity.onConnectivityChanged.listen(
      (result) {
        _checkStatus(result);
      },
    );
  }

  Future<bool> isConnected() async {
    try {
      if (kIsWeb) {
        return true;
      }

      final result = await InternetAddress.lookup(
        _lookupDomain,
      );

      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return Future.value(false);
    }
  }

  // I we want to observe from UI
  void _checkStatus(
    List<ConnectivityResult> result,
  ) async {
    bool isOnline = false;

    try {
      isOnline = await isConnected();
    } on SocketException catch (_) {
      isOnline = false;
    }

    _controller.sink.add(
      {
        result: isOnline,
      },
    );
  }

  void disposeStream() => _controller.close();
}
