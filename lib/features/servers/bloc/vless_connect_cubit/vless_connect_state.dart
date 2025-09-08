part of 'vless_connect_cubit.dart';

@immutable
sealed class VlessConnectState {}

final class VlessConnectInitial extends VlessConnectState {}

final class VlessConnectLoading extends VlessConnectState {}

final class VlessConnectFailed extends VlessConnectState {}

final class VlessConnectSuccess extends VlessConnectState {}
