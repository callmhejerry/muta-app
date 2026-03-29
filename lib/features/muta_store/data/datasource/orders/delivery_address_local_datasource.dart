import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../dto/delivery_address_info.dart';

class DeliveryAddressLocalDatasource {
  final String _storageKey = 'delivery_address';

  Future<DeliveryAddressInfo?> getDeliveryAddress() async {
    final sharedPref = await SharedPreferences.getInstance();

    final jsonString = sharedPref.getString(_storageKey);
    if (jsonString == null) return null;
    final Map<String, dynamic> json = Map<String, dynamic>.from(
      jsonDecode(jsonString),
    );
    return DeliveryAddressInfo.fromJson(json);
  }

  Future<void> saveDeliveryAddress(DeliveryAddressInfo info) async {
    final sharedPref = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(info.toJson());
    await sharedPref.setString(_storageKey, jsonString);
  }
}
