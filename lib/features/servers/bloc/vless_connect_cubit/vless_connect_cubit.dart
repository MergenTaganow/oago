import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
import 'package:meta/meta.dart';
import 'package:flutter_v2ray/flutter_v2ray.dart';
import 'package:oago/features/connection/server_model.dart';
import 'package:http/http.dart' as http;
part 'vless_connect_state.dart';

class VlessConnectCubit extends Cubit<VlessConnectState> {
  VlessConnectCubit() : super(VlessConnectInitial());

  String status='';

  connectToVless(VpnServer vpnServer) async {
    final FlutterV2ray flutterV2ray = FlutterV2ray(
      onStatusChanged: (status) {
        print(status.state);
      },
    );

    await flutterV2ray.initializeV2Ray();

    String link = vpnServer.key ?? '';
    V2RayURL parser = FlutterV2ray.parseFromURL(link);

// Get Server Delay
    print('-------${flutterV2ray.getServerDelay(config: parser.getFullConfiguration())}ms');

// Permission is not required if you using proxy only
    if (await flutterV2ray.requestPermission()) {
      flutterV2ray.startV2Ray(
        remark: parser.remark,
        // The use of parser.getFullConfiguration() is not mandatory,
        // and you can enter the desired V2Ray configuration in JSON format
        config: parser.getFullConfiguration(),
        blockedApps: null,
        bypassSubnets: null,
        proxyOnly: false,
      );
    }
  }

  connectToFirstWorkingVlessServer(List<VpnServer> servers) async {
    final FlutterV2ray flutterV2ray = FlutterV2ray(
      onStatusChanged: (newStatus) {
        status=newStatus.state;
        print('V2Ray status: ${newStatus.state}');
      },
    );

    await flutterV2ray.initializeV2Ray();

    for (final server in servers) {
      final link = server.key ?? '';
      final parser = FlutterV2ray.parseFromURL(link);

      print("🔄 Trying server: ${server.ip}:${server.port}");

      final permissionGranted = await flutterV2ray.requestPermission();
      if (!permissionGranted) {
        print('❌ VPN permission denied');
        return;
      }

      await flutterV2ray.startV2Ray(
        remark: parser.remark,
        config: parser.getFullConfiguration(),
        proxyOnly: false,
      );

      // Wait a few seconds to stabilize the connection
      await Future.delayed(const Duration(seconds: 5));


      if(status=="CONNECTED") {
        final bool isWorking = await httpTest();
        if (isWorking) {
          print("✅ Connected to working server: ${parser.remark}");
          return;
        } else {
          print("❌ Server failed test, stopping and trying next...");
          await flutterV2ray.stopV2Ray();
          await Future.delayed(const Duration(seconds: 2));
        }
      }else {
        print("❌ could not connected...");
        await flutterV2ray.stopV2Ray();
        await Future.delayed(const Duration(seconds: 2));
      }
    }

    print("🚫 No working VLESS servers found.");
  }
}

Future<bool> pingTest({String ip = '8.8.8.8'}) async {
  try {
    final result = await Process.run('ping', ['-c', '1', ip]).timeout(const Duration(seconds: 5));
    return result.exitCode == 0;
  } catch (e) {
    print('Ping failed: $e');
    return false;
  }
}

Future<bool> httpTest() async {
  try {
    final response = await http
        .get(Uri.parse("https://www.google.com/generate_204"))
        .timeout(const Duration(seconds: 5));
    return response.statusCode == 204;
  } catch (_) {
    return false;
  }
}
