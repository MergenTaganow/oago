import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
import 'package:meta/meta.dart';
import 'package:oago/features/connection/server_model.dart';

part 'vpn_connect_state.dart';

class HttpConnectCubit extends Cubit<VpnConnectState> {
  static const MethodChannel _channel = MethodChannel('com.yourcompany.proxyapp/proxy');
  HttpConnectCubit() : super(VpnConnectInitial());


  Future<void> connectToProxy(VpnServer vpnServer) async {
    emit(VpnConnecting());

    try {
      final result = await _channel.invokeMethod('startVpn', {
        'ip': vpnServer.ip,
        'port': vpnServer.port,
      });
      emit(VpnConnected(result));
    } catch (e) {
      emit(VpnConnectionError(e.toString()));
    }
  }
}
