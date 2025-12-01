import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class sharpref {
  int usercodelogin=0;
 Future<void> retrieveuserstoryInfo() async {
    //WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences prefs1 = await SharedPreferences.getInstance();
    usercodelogin = prefs1.getInt('idwhoseler') ?? 0;
    // classname = prefs1.getString('marhalahname').toString() ?? "0";
    // subjectname = prefs1.getString('subjectName').toString() ?? "0";
    // form_name = prefs1.getString('formname').toString() ?? "0";
  }

}