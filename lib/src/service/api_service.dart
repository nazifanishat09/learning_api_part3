import 'dart:developer';

import 'package:api_part3/src/config/app_config.dart';
import 'package:dio/dio.dart';

import '../models/user_model.dart';

class ApiService {
  final Dio _dio = Dio();
  Future<List<UserModel>> getUser() async {
    try {
      final res = await _dio.get('$baseUrl/users');

      if (res.statusCode == 200) {
        List<dynamic> user = res.data['users'];

        log("====================================== ${res.data}");
        log("===============----🎈🎈🎈🎈🎈🎈🎈🎈🎈🎈🎈🎈 ${res.statusCode}");
        return user.map((json) => UserModel.fromJson(json)).toList();
      }

      throw Exception('Failed to load User');
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
