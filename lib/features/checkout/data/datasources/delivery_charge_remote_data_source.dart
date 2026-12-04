
import 'dart:convert';

import 'package:cartnova_app/core/constants/api_constants.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class DeliveryChargeRemoteDataSource {
  final http.Client _client;

  DeliveryChargeRemoteDataSource({http.Client? client})
      : _client = client ?? http.Client();

  Future<double> getDeliveryCharge() async {
    final preferences = await SharedPreferences.getInstance();
    final token = preferences.getString('auth_token');

    if (token == null || token.isEmpty) {
      throw Exception('Please login to get delivery charge.');
    }

    final response = await _client.get(
      Uri.parse('${ApiConstants.baseUrl}/delivery-charge'),
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load delivery charge (${response.statusCode}).',
      );
    }

    final decoded = jsonDecode(response.body);

    if (decoded['success'] != true || decoded['data'] == null) {
      throw Exception('Invalid delivery charge response.');
    }

    final charge = decoded['data']['delivery_charge'];

    if (charge == null) {
      throw Exception('Delivery charge is missing.');
    }

    return double.parse(charge.toString());
  }
}
