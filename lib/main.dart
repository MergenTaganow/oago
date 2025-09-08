import 'package:flutter/material.dart';
import 'package:oago/features/connection/connection_page.dart';
import 'package:oago/features/login/login_page.dart';
import 'package:oago/features/servers/bloc/get_server_cubit/get_servers_cubit.dart';
import 'package:oago/main.dart';

import 'features/servers/bloc/VpnConnect_cubit/vpn_connect_cubit.dart';
import 'features/servers/bloc/selected_server_cubit/selected_server_cubit.dart';
import 'features/servers/bloc/vless_connect_cubit/vless_connect_cubit.dart';
export 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => GetServersCubit(), lazy: true),
        BlocProvider(create: (context) => SelectedServerCubit(), lazy: false),
        BlocProvider(create: (context) => HttpConnectCubit(), lazy: false),
        BlocProvider(create: (context) => VlessConnectCubit(), lazy: false),
      ],
      child: const MaterialApp(
        home: ConnectionPage(),
      ),
    );
  }
}
