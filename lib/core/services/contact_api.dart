import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

//import 'package:fluttertoast/fluttertoast.dart';

import 'dart:async';

//import 'package:readcontact/Api.dart';
  final String baseUrl ='http://localhost:5243/api/contactphonapi/Addcontactphon'; // Replace with your API base URL

Future addcontact(
    String? contact_name,
    String? contact_phone,
    
    ) async {
  var urladdcontact =baseUrl ;

  var data = {
    'contact_name': (contact_name),
    'contact_phone': (contact_phone),
    
  };

  var response = await http
      .post(Uri.parse(urladdcontact), body: json.encode(data))
      .timeout(const Duration(seconds: 20));
  if (response.statusCode == 200) {
    var data1 = json.decode(response.body);

    // if (data1.toString() == "Success") {
    //   Fluttertoast.showToast(
    //     msg: 'تم الحفظ الى سجل الطالب',
    //     backgroundColor: Colors.teal,
    //     textColor: Colors.white,
    //     toastLength: Toast.LENGTH_SHORT,
    //   );
    // }
  }
}
