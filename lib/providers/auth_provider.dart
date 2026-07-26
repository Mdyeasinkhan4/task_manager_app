
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../controller/auth_controller.dart';
import '../data/model/api_response.dart';
import '../data/model/user_model.dart';
import '../data/service/api_caller.dart';
import '../utils/urls.dart';

class AuthProvider extends ChangeNotifier{
  bool isLoading = false;
  String ? errorMessage;

  void setLoading(bool value){
    isLoading = value;
    notifyListeners();
  }


  Future<bool>signIn(String email,String password) async {

    final ApiResponse response = await ApiCaller.PostRequest(url: TMUrls.SignInURL,
        body: {
          "email":email,
          "password":password
        }

    );


    if(response.isSuccess){
      UserModel model = UserModel.fromJson(response.responseData['data']);

      String accessToken = response.responseData['token'];
      AuthController.saveUserData(model, accessToken);

      return true;


    }else{
      return false;

    }
  }

  Future<bool> signUp({
    required String email,
    required String firstName,
    required String lastName,
    required String mobile,
    required String password,
  }) async {
    setLoading(true);
    final ApiResponse response = await ApiCaller.PostRequest(
      url: TMUrls.SignUpURL,
      body: {
        "email": email,
        "firstName": firstName,
        "lastName": lastName,
        "mobile": mobile,
        "password": password,
      },
    );
    setLoading(false);

    if (response.isSuccess) {
      return true;
    } else {
      errorMessage = response.errorMessage;
      return false;
    }
  }


  Future<bool> updateProfile({
    required String email,
    required String firstName,
    required String lastName,
    required String mobile,
    String? password,
  }) async {
    setLoading(true);
    Map<String, dynamic> body = {
      "email": email,
      "firstName": firstName,
      "lastName": lastName,
      "mobile": mobile,
    };

    if (password != null && password.isNotEmpty) {
      body["password"] = password;
    }

    final ApiResponse response = await ApiCaller.PostRequest(
      url: TMUrls.updateProfileURL,
      body: body,
    );

    setLoading(false);

    if (response.isSuccess) {
      UserModel updatedUser = UserModel(
        email: email,
        firstName: firstName,
        lastName: lastName,
        mobile: mobile,
      );
      await AuthController.updateUserData(updatedUser);
      AuthController.userData = updatedUser;
      notifyListeners();
      return true;
    }

    errorMessage = response.errorMessage;
    return false;
  }




}