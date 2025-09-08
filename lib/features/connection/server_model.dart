class VpnServer {
  final String? protocol;
  final String? ip;
  final String? hostname;
  final String? port;
  final String? username;
  final String? password;
  final String? country;
  final String? flag;
  final num? speed;
  final num? sideIndex;
  final DateTime? createdAt;
  final String? method;
  final String? key;

  VpnServer({
    required this.protocol,
    required this.ip,
    required this.hostname,
    required this.port,
    required this.username,
    required this.password,
    required this.country,
    required this.flag,
    required this.speed,
    required this.sideIndex,
    required this.createdAt,
    required this.method,
    required this.key,
  });

  factory VpnServer.fromMap(Map<String, dynamic> map) {
    return VpnServer(
      protocol: map['PROTOCOL'],
      ip: map['IP'],
      hostname: map['HOSTNAME'],
      port: map['PORT'],
      username: map['USERNAME'],
      password: map['PASSWORD'],
      country: map['COUNTRY'],
      flag: map['FLAG'],
      speed: map['SPEED'],
      sideIndex: map['SIDE_INDEX'],
      createdAt: map['CREATED_AT'],
      method: map['METHOD'],
      key: map['KEY'],
    );
  }

  static List<VpnServer> fromSheet(List<dynamic> rows) {
    if (rows.isEmpty) return [];

    // Skip header row
    return rows.skip(1).map((row) {
      return VpnServer(
        protocol: row.length > 0 ? row[0] : null,
        ip: row.length > 1 ? row[1] : null,
        hostname: row.length > 2 ? row[2] : null,
        port: row.length > 3 ? row[3] : null,
        username: row.length > 4 ? row[4] : null,
        password: row.length > 5 ? row[5] : null,
        country: row.length > 6 ? row[6] : null,
        flag: row.length > 7 ? row[7] : null,
        speed: row.length > 8 && row[8] != null ? num.tryParse(row[8].toString()) : null,
        sideIndex: row.length > 9 && row[9] != null ? num.tryParse(row[9].toString()) : null,
        createdAt: row.length > 10 && row[10] != null ? DateTime.tryParse(row[10]) : null,
        method: row.length > 11 ? row[11] : null,
        key: row.length > 12 ? row[12] : null,
      );
    }).toList();
  }
}
