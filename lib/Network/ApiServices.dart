
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:lvs_innovation/Model/Login/LoginRes.dart';
import 'dart:async';
import 'package:lvs_innovation/Utils/Utils.dart';

class ApiServices
{
  //----------------------------------- Get Api Token And Pass Header ------------------------------//

  Map<String, String> header = {
    'Authorization' : 'Bearer ${GetStorage().read('token')??""}',
    "Content-Type": "application/form-data",
    'Accept': 'application/json'
  };

  Map<String, String> jsonHeader = {
    "Authorization": "Bearer ${GetStorage().read('token')??""}",
    "Content-Type": "application/json",
    'Accept': 'application/json'
  };

  Map<String, String> multipartHeader = {
    "Authorization": "Bearer ${GetStorage().read('token')??""}",
    "Content-Type": "multipart/form-data",
    'Accept': 'application/json'
  };

  //----------------------------------- Login ------------------------------//

  Future<LoginRes?> login(dynamic data) async
  {
    try
    {
      var url = Uri.parse('${Utils.baseUrl}login');
      var response = await http.post(url,body: data);

      var responseData = response.bodyBytes;
      var responseString = String.fromCharCodes(responseData);
      if(kDebugMode) {
        log("Login Response Data...$responseString");
      }

      if (response.statusCode == 200 || response.statusCode == 201)
      {
        LoginRes? model = loginResFromJson(response.body);
        return model;
      }
      else
      {
        var message = Utils.statusCodeErrorHandler(response.statusCode);
        Utils.toastMessage(message.toString());
      }
    }
    catch (e) {
      log(e.toString());
    }
    return null;
  }
}