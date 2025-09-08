import 'package:http/http.dart' as http;
import 'dart:async';

class ApiPingResult {
  final String url;
  final bool isConnectable;
  final int? responseTimeMs;

  ApiPingResult({required this.url, required this.isConnectable, this.responseTimeMs});

  @override
  String toString() {
    return '[$url] - ${isConnectable ? "✅" : "❌"} - ${responseTimeMs != null ? "$responseTimeMs ms" : "No response"}';
  }

  Future<List<ApiPingResult>> pingList(List<String> apiUrls) async {
    List<ApiPingResult> results = [];

    for (String url in apiUrls) {
      final stopwatch = Stopwatch()..start();
      try {
        final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 5));
        stopwatch.stop();
        if (response.statusCode == 200) {
          results.add(ApiPingResult(
            url: url,
            isConnectable: true,
            responseTimeMs: stopwatch.elapsedMilliseconds,
          ));
        } else {
          results.add(ApiPingResult(url: url, isConnectable: false));
        }
      } catch (_) {
        stopwatch.stop();
        results.add(ApiPingResult(url: url, isConnectable: false));
      }
    }

    return results;
  }

  Future<ApiPingResult> pingSingle(String apiUrls) async {
    late ApiPingResult result;

    final stopwatch = Stopwatch()..start();
    try {
      final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 5));
      stopwatch.stop();
      if (response.statusCode == 200) {
        result = ApiPingResult(
          url: url,
          isConnectable: true,
          responseTimeMs: stopwatch.elapsedMilliseconds,
        );
      } else {
        result = ApiPingResult(url: url, isConnectable: false);
      }
    } catch (_) {
      stopwatch.stop();
      result = ApiPingResult(url: url, isConnectable: false);
    }

    return result;
  }
}
