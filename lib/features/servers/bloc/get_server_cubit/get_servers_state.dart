part of 'get_servers_cubit.dart';

@immutable
sealed class GetServersState {}

final class GetServersInitial extends GetServersState {}

final class GetServersLoading extends GetServersState {}

final class GetServersFailed extends GetServersState {}

final class GetServersSuccess extends GetServersState {
  final List<VpnServer> allServers;
  final List<VpnServer> workingServers;
  GetServersSuccess({required this.allServers, required this.workingServers});
}
