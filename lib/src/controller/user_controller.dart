import 'dart:convert';

import 'package:api_part3/src/models/user_model.dart';
import 'package:api_part3/src/service/api_service.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  final ApiService apiService = ApiService();

  RxList<UserModel> userList = <UserModel>[].obs;

  RxBool isLoading = false.obs;

  RxString errorMassenge = ''.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fatchUser();
  }

  Future<void> fatchUser() async {
    try{
isLoading.value = true;
errorMassenge.value = '';

final res = await apiService.getUser();

userList.value = res;
//userList.value = res.map((json)=> UserModel.fromJson(json)).toList();



    }catch(e){errorMassenge.value = e.toString();}
  }
}
