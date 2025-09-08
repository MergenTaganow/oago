import 'dart:async';
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:oago/features/connection/server_model.dart';
import 'package:oago/features/servers/bloc/VpnConnect_cubit/vpn_connect_cubit.dart';
import 'package:oago/features/servers/bloc/get_server_cubit/get_servers_cubit.dart';
import 'package:oago/features/servers/bloc/selected_server_cubit/selected_server_cubit.dart';
import 'package:oago/features/servers/bloc/vless_connect_cubit/vless_connect_cubit.dart';
import 'package:oago/main.dart';
// import 'package:openvpn_flutter/openvpn_flutter.dart';

class ConnectionPage extends StatefulWidget {
  const ConnectionPage({super.key});

  @override
  State<ConnectionPage> createState() => _ConnectionPageState();
}

class _ConnectionPageState extends State<ConnectionPage> {
  // late OpenVPN openvpn;
  // late VpnStatus? status;
  // late VPNStage? stage;
  Completer<bool>? _connectionResultCompleter;
  bool isConnected = false;
  VpnServer? selectedServer = null;

  @override
  void initState() {
    super.initState();
    // _initializeVPN();
  }

  // String convertBufferToConfig(String buffer) {
  //   var config = utf8.decode(base64.decode(buffer));
  //   if (config.contains('cipher AES-128-CBC') && !config.contains('data-ciphers')) {
  //     config = config.replaceAll('cipher AES-128-CBC', '''cipher AES-128-CBC
  //   data-ciphers 'AES-128-CBC'
  //   data-ciphers-fallback 'AES-128-CBC\'''');
  //   }
  //   if (config.contains('cipher AES-256-CBC') && !config.contains('data-ciphers')) {
  //     config = config.replaceAll('cipher AES-256-CBC', '''cipher AES-256-CBC
  //   data-ciphers 'AES-256-CBC'
  //   data-ciphers-fallback 'AES-256-CBC\'''');
  //   }
  //   return config;
  // }

  // Future<void> _initializeVPN() async {
  //   openvpn =
  //       OpenVPN(onVpnStatusChanged: _onVpnStatusChanged, onVpnStageChanged: _onVpnStageChanged);
  //   openvpn
  //       .initialize(
  //           groupIdentifier: "GROUP_IDENTIFIER",
  //
  //           ///Example 'group.com.laskarmedia.vpn'
  //           providerBundleIdentifier: "NETWORK_EXTENSION_IDENTIFIER",
  //
  //           ///Example 'id.laskarmedia.openvpnFlutterExample.VPNExtension'
  //           localizedDescription: "LOCALIZED_DESCRIPTION")
  //       .then((value) => print('initialized-----0000-0---'));
  // }

  // void _onVpnStatusChanged(VpnStatus? vpnStatus) {
  //   setState(() {
  //     status = vpnStatus;
  //   });
  // }
  //
  // void _onVpnStageChanged(VPNStage? stage, String string) {
  //   print('_onVpnStageChanged --- ${stage.toString()}---$string');
  //   if (stage == VPNStage.connected) {
  //     isConnected = true;
  //     _connectionResultCompleter?.complete(true);
  //   } else if (stage == VPNStage.disconnected ||
  //       stage == VPNStage.error ||
  //       stage == VPNStage.exiting) {
  //     if (!isConnected) {
  //       _connectionResultCompleter?.complete(false);
  //     }
  //   }
  //   setState(() {
  //     this.stage = stage;
  //   });
  // }

  // void disconnect() {
  //   openvpn.disconnect();
  // }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            if (selectedServer != null) {
              // context.read<HttpConnectCubit>().connectToProxy(selectedServer!);
              // context.read<VlessConnectCubit>().connectToVless(selectedServer!);
            }
          },
          child: const Icon(Icons.private_connectivity),
        ),
        appBar: AppBar(title: const Text('VPN Home')),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    context.read<GetServersCubit>().getServers();
                  },
                  child: const Text('Get list'),
                ),
              ),
              Expanded(
                child: BlocBuilder<GetServersCubit, GetServersState>(
                  builder: (context, state) {
                    if (state is GetServersSuccess) {
                      return ListView.separated(
                        itemCount: state.workingServers.length,
                        itemBuilder: (context, index) {
                          return BlocBuilder<SelectedServerCubit, SelectedServerState>(
                            builder: (context, selectedState) {
                              var selected = (selectedState.selectedServer?.ip ?? '') +
                                  (selectedState.selectedServer?.port ?? "");
                              var current = (state.workingServers[index].ip ?? '') +
                                  (state.workingServers[index].port ?? "");
                              return GestureDetector(
                                onTap: () {
                                  // selectedServer = state.workingServers[index];
                                  // context
                                  //     .read<SelectedServerCubit>()
                                  //     .selectServer(state.workingServers[index]);
                                  context
                                      .read<VlessConnectCubit>()
                                      .connectToFirstWorkingVlessServer(state.workingServers);
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: selected == current ? Colors.yellowAccent : Colors.grey,
                                  ),
                                  padding: const EdgeInsets.all(6),
                                  child: Text((state.workingServers[index].ip ?? '') +
                                      ":" +
                                      (state.workingServers[index].port ?? '')),
                                ),
                              );
                            },
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) => Container(height: 8),
                      );
                    }
                    return Container();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
