import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:otp_authentication/api/model/model.dart';

class ApiSevice {
  static const String url = "https://fakestoreapi.com/products";

  Null get id => null;

  Future<List<Model>> fetch() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      print("response : ${response.body}");
      List data = jsonDecode(response.body);
      return data.map((e) => Model.fromJson(e)).toList();
    } else {
      throw Exception("failed to load");
    }
  }

  Future<void> createUser(Model myProduct) async {
    final url = Uri.parse("https://fakestoreapi.com/products");
    try {
      final response = await http.post(
        url,
        headers: {'content-type': 'application/json'},
        body: jsonEncode(myProduct.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        print("response: ${responseData["id"]}");
      } else {
        print("error ${response.statusCode}");
      }
    } catch (error) {
      print("threon error $error");
    }
  }
  Future<Model> fetchSingleProduct(int id) async {
  final response = await http.get(
    Uri.parse('https://fakestoreapi.com/products/$id'),
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return Model.fromJson(data);
  } else {
    throw Exception('Failed to load product');
  }
}
}
