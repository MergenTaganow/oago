part of 'vpn_connect_cubit.dart';

@immutable
sealed class VpnConnectState {}

final class VpnConnectInitial extends VpnConnectState {}

class VpnConnected extends VpnConnectState {
  final String message;
  VpnConnected(this.message);
}

class VpnDisconnected extends VpnConnectState {}

class VpnConnecting extends VpnConnectState {}

class VpnConnectionError extends VpnConnectState {
  final String error;
  VpnConnectionError(this.error);
}
