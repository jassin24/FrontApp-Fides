import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  Future<void> save(String key, dynamic value) async {
    final pref = await SharedPreferences.getInstance();
    pref.setString(key, json.encode(value));
  }

  Future<dynamic> read(String key) async {
    final pref = await SharedPreferences.getInstance();
    if (pref.getString(key) != null) {
      return json.decode(pref.getString(key)!);
    }
    return null;
  }

  Future<bool> remove(String key) async {
    final pref = await SharedPreferences.getInstance();
    return pref.remove(key);
  }

  Future<bool> contains(String key) async {
    final pref = await SharedPreferences.getInstance();
    return pref.containsKey(key);
  }
}
