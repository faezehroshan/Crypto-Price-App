import 'dart:convert';

import 'package:http/http.dart' as http;
import 'constant/constant.dart';

class Network {
  const Network();

  Future<dynamic> getData({required String url}) async {
    http.Response response = await http.get(Uri.parse(priceUrl));
    if (response.statusCode == 200) {
      final body = response.body;
      final data = jsonDecode(body);
      return data;
    } else {
      print(response.statusCode);
    }
  }
}
