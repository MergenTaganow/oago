part of 'selected_server_cubit.dart';

@immutable
sealed class SelectedServerState {
  final VpnServer? selectedServer;
  const SelectedServerState(this.selectedServer);
}

final class SelectedServerSuccess extends SelectedServerState {
  const SelectedServerSuccess(super.selectedServer);
}
