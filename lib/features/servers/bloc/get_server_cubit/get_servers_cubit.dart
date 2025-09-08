import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
import 'package:meta/meta.dart';
import 'package:googleapis/sheets/v4.dart';
import 'package:googleapis_auth/auth_io.dart';
import 'package:oago/features/connection/server_model.dart';
import 'dart:io';
import 'package:http/io_client.dart';

part 'get_servers_state.dart';

final _scopes = [SheetsApi.spreadsheetsReadonlyScope];

class GetServersCubit extends Cubit<GetServersState> {
  GetServersCubit() : super(GetServersInitial());

  List<VpnServer> allServers = [];
  List<VpnServer> workingServers = [];

  getServers() async {
    emit.call(GetServersLoading());

    final credentialsJson = await rootBundle.loadString('assets/credentials.json');
    final credentialsMap = json.decode(credentialsJson);

    final accountCredentials = ServiceAccountCredentials.fromJson(credentialsMap);
    final client = await clientViaServiceAccount(accountCredentials, _scopes);

    final sheetsApi = SheetsApi(client);

    final response = await sheetsApi.spreadsheets.values
        .get("1lRPnB4F6-9R4qLNXNonlnciPRo26bSpKMfjl3SmH-po", 'All servers!A:M');
    client.close();

    print(response.values.toString());

    var rows = response.values;

    if (rows == null || rows.isEmpty) {
      print('No data found');
      return;
    }

    allServers = VpnServer.fromSheet(rows);
    print("before sending to test length is ${allServers.length}");
    getWorkingServers();
  }

  getWorkingServers() async {
    const int batchSize = 200;

    // Filter only HTTP and HTTPS protocol servers
    final filteredServers = allServers.where((s) => s.protocol?.toLowerCase() == 'vless').toList();

    // Emit current state after each batch is processed
    emit(GetServersSuccess(
      allServers: allServers,
      workingServers: filteredServers,
    ));


    // for (int i = 0; i < filteredServers.length; i += batchSize) {
    //   final batch = filteredServers.skip(i).take(batchSize);
    //   final workingBatch = <VpnServer>[];
    //
    //   final futures = batch.map((server) async {
    //     final working = await isProxyWorking(vpnServer: server);
    //     print("${server.ip}:${server.port} --- $working");
    //
    //     if (working) {
    //       workingBatch.add(server);
    //     }
    //   });
    //
    //   await Future.wait(futures);
    //
    //   workingServers.addAll(workingBatch);
    //
    //   // Emit current state after each batch is processed
    //   emit(GetServersSuccess(
    //     allServers: allServers,
    //     workingServers: workingServers,
    //   ));
    //
    //   print('✔️ Checked ${i + batch.length} / ${filteredServers.length}');
    // }

    print('✅ Finished checking. Total working: ${workingServers.length}');
  }
}

Future<bool> isProxyWorking({required VpnServer vpnServer}) async {
  try {
    HttpClient client = HttpClient();

    // Configure proxy and SSL behavior
    client.findProxy = (uri) => "PROXY ${vpnServer.ip}:${vpnServer.port}";
    client.badCertificateCallback = (X509Certificate cert, String host, int port) => true;

    final ioClient = IOClient(client);

    final url = Uri.parse('${vpnServer.protocol}://httpbin.org/ip');

    final response = await ioClient.get(url).timeout(const Duration(seconds: 5));

    client.close(force: true);
    return response.statusCode == 200;
  } catch (_) {
    return false;
  }
}
