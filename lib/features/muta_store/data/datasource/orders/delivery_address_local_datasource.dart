import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../dto/delivery_address_info.dart';

class DeliveryAddressLocalDatasource {
  final String _storageKey = 'delivery_address';

  DeliveryAddressInfo? _cachedDeliveryAddress;

  DeliveryAddressInfo? get cachedDeliveryAddress => _cachedDeliveryAddress;

  Future<DeliveryAddressInfo?> getDeliveryAddress() async {
    if (_cachedDeliveryAddress != null) {
      return _cachedDeliveryAddress;
    }
    final sharedPref = await SharedPreferences.getInstance();

    final jsonString = sharedPref.getString(_storageKey);
    if (jsonString == null) return null;
    final Map<String, dynamic> json = Map<String, dynamic>.from(
      jsonDecode(jsonString),
    );
    _cachedDeliveryAddress = DeliveryAddressInfo.fromJson(json);
    return _cachedDeliveryAddress;
  }

  Future<void> saveDeliveryAddress(DeliveryAddressInfo info) async {
    _cachedDeliveryAddress = info;

    final sharedPref = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(info.toJson());
    await sharedPref.setString(_storageKey, jsonString);
  }
}
