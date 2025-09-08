import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:oago/features/connection/server_model.dart';

part 'selected_server_state.dart';

class SelectedServerCubit extends Cubit<SelectedServerState> {
  SelectedServerCubit() : super(SelectedServerSuccess(null));

  VpnServer? selectedServer = null;

  selectServer(VpnServer newServer) {
    selectedServer = newServer;
    emit.call(SelectedServerSuccess(selectedServer));
  }
}
