import 'dart:io';

import 'package:flutter/material.dart';
import 'package:owner/core/models/sectore_model.dart';
import 'package:owner/core/repositories/wholesaler_repository.dart';
import 'package:owner/ui/routes/route_name.dart';
import 'package:owner/ui/utils/ui_tools/my_alert_dialog.dart';
import 'package:owner/ui/utils/ui_tools/my_border.dart';
import 'package:owner/ui/widgets/image_preview.dart';
import 'package:owner/ui/widgets/reusable_text_field.dart';
import 'package:provider/provider.dart';
import 'package:owner/core/repositories/wholesaler_repository.dart';

import '../../core/models/sigin_up_model.dart';
import '../../core/models/user_model.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
    List<sectorModel> _sector = [];
  late FocusNode _nameTradingNode;
  late FocusNode _fullnameNode;
  late FocusNode _passwordNode;
  late FocusNode _emailNode;
    final TextEditingController idsector=TextEditingController();
  late FocusNode _phoneNode;
  late FocusNode _addressNode;
    late FocusNode _selectedSectorId;
  late final FocusNode _descriptionFocusNode;

  String _pickedLogoPath = '';
  String _pickedRecordImgPath = '';
  final _formKey = GlobalKey<FormState>();
  late SignUpModel _wholesaler;
  late String _password;
  late bool _isEmailValid;
  late bool _isLoading;
  String sectorname='';
init() async {
     List<sectorModel>   _sector1 = await WholesalerProvider().fetchsector();
    setState(() {
      _sector=_sector1;
    });
  }
  @override
  void initState() {
    super.initState();
init();
    _wholesaler = SignUpModel(
    //   phone: 0,
    //   nametrading: '',
      logo: '',
       recordImg: '',
    //   userId: 1,
    //   idSector:1, //_getSelectedsectorId(),
    //   fullname: '',
    //   email: '',
    //   password: null,
    //   confirmPassword: null,
     );
    _isLoading = false;
    _isEmailValid = true;
    _nameTradingNode = FocusNode();
    _fullnameNode = FocusNode();
    _passwordNode = FocusNode();
    _emailNode = FocusNode();
    _phoneNode = FocusNode();
    _addressNode = FocusNode();
    _selectedSectorId = FocusNode();
    _descriptionFocusNode = FocusNode();


  }

  @override
  void dispose() {
    _nameTradingNode.dispose();
    _fullnameNode.dispose();
    _passwordNode.dispose();
    _emailNode.dispose();
    _phoneNode.dispose();
    _addressNode.dispose();
   _selectedSectorId.dispose();

    super.dispose();
  }

int _getSelectedsectorId() {
    // هنا يجب تنفيذ المنطق للحصول على idCateg من _categories
    // هذا مثال افتراضي، يجب تعديله حسب هيكل بيانات الفئات لديك
    print('dddddddddddddddddddddddddddddd');
   // print(_sector[0].idSector);
    if (_sector.isNotEmpty && _sector[0] is sectorModel) {
      return _sector.firstWhere(
        (category) => category.name ==idsector.text,
        orElse: () => _sector[0],
      ).idSector;
    }
    else{
    return 1; // قيمة افتراضية في حالة عدم العثور

    }
  }

  void _submitForm() async {
    final isValid = _formKey.currentState!.validate();
    // FocusScope.of(context).unfocus();
    if (isValid) {
      _formKey.currentState!.save();
      final authProvider = Provider.of<WholesalerProvider>(context, listen: false);
      setState(() => _isLoading = true);

      try {

        print("idsector.text ====> ${idsector.text} ");
        await authProvider.signUp( _wholesaler,File(_wholesaler.logo),File(_wholesaler.recordImg));
        Navigator.of(context).pushNamedAndRemoveUntil(
          RouteName.bottomBarScreen,
          (Route<dynamic> route) => false,
        );
      } catch (error) {
        if (error.toString().toLowerCase().contains('email')) {
          setState(() => _isEmailValid = false);
          _formKey.currentState!.validate();
        } else if (error.toString().toLowerCase().contains('network')) {
          MyAlertDialog.connectionError(context);
        } else {
          MyAlertDialog.error(context, error.toString());
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
                20, MediaQuery.of(context).size.height * 0.06, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'تسجيل تاجر جملة',
                  style: TextStyle(fontSize: 22),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.04),

                _buildImageUploader(
                  'شعار المتجر',
                  _pickedLogoPath,
                  (path) {
                    setState(() {
                      _pickedLogoPath = path;
                      _wholesaler.logo = path;
                    });
                  },
                ),
                SizedBox(height: 16),

                _buildImageUploader(
                  'السجل التجاري',
                  _pickedRecordImgPath,
                  (path) {
                    setState(() {
                      _pickedRecordImgPath = path;
                      _wholesaler.recordImg = path;
                    });
                  },
                ),
                SizedBox(height: 16),

                if (!_isEmailValid)
                  Container(
                    padding: const EdgeInsets.only(top: 14),
                    child: const Text(
                      'البريد الإلكتروني موجود بالفعل',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  ),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // حقل الاسم التجاري
                      ReusableTextField(
                        valueKey: 'NameTrading',
                        focusNode: _nameTradingNode,
                        labelText: 'الاسم التجاري',
                        hintText: 'أدخل الاسم التجاري',
                        validator: (value) => value!.isEmpty ? 'مطلوب' : null,
                        onSaved: (value) => _wholesaler.nametrading = value!,
                      ),
                      // حقل الاسم الكامل
                      ReusableTextField(
                        valueKey: 'Fullname',
                        focusNode: _fullnameNode,
                        labelText: 'الاسم الكامل',
                        hintText: 'أدخل الاسم الكامل',
                        validator: (value) => value!.isEmpty ? 'مطلوب' : null,
                        onSaved: (value) => _wholesaler.fullname = value!,
                      ),
                      // حقل البريد الإلكتروني
                      ReusableTextField(
                        valueKey: 'Email',
                        focusNode: _emailNode,
                        labelText: 'البريد الإلكتروني',
                        hintText: 'أدخل بريدك الإلكتروني',
                        validator: (value) {
                          if (value!.isEmpty) return 'مطلوب';
                          if (!_isEmailValid) return 'البريد الإلكتروني موجود بالفعل';
                          return null;
                        },
                        onSaved: (value) => _wholesaler.email = value!,
                      ),
                      // حقل رقم الهاتف (يتم تحويله إلى int)
                      ReusableTextField(
                        valueKey: 'Phone',
                        focusNode: _phoneNode,
                        labelText: 'رقم الهاتف',
                        hintText: 'أدخل رقم الهاتف',
                        keyboardType: TextInputType.phone,
                        validator: (value) => value!.isEmpty ? 'مطلوب' : null,
                        onSaved: (value) =>
                            _wholesaler.phone = value,
                      ),
                      // حقل العنوان
                      ReusableTextField(
                        valueKey: 'Address',
                        focusNode: _addressNode,
                        labelText: 'العنوان',
                        hintText: 'أدخل العنوان',
                        validator: (value) => value!.isEmpty ? 'مطلوب' : null,
                        onSaved: (value) => _wholesaler.address = value!,
                      ),
                            DropdownButtonFormField(
                          focusNode: _selectedSectorId,
                          onTap: () {
                            FocusScope.of(context)
                                .requestFocus(_descriptionFocusNode);
                          },
                          items:_sector
                              .map(
                                (category) => DropdownMenuItem<sectorModel>(
                                  value: category,
                                  child: Text(category.name),
                                ),
                              )
                              .toList(),
                          onChanged: (sectorModel? value) {
                            if(value != null){
                              _wholesaler.idSector = value.idSector;
 setState(() {
                              print("====999=> ${value.idSector}");
                              // _wholesaler.idSector = value.toString();
                            });
                            }
                           
                          },
                          decoration: InputDecoration(
                            enabledBorder:
                                MyBorder.underlineInputBorder(context),
                          ),
                        ),

                   
                      SizedBox(height: 16),
                      // حقل كلمة المرور
                      ReusableTextField(
                        valueKey: 'Password',
                        focusNode: _passwordNode,
                        labelText: 'كلمة المرور',
                        hintText: 'أدخل كلمة المرور',
                       //obscureText: true,
                        validator: (value) =>
                            value!.length < 6 ? '6 أحرف على الأقل' : null,
                        onSaved: (value) {
                          _password = value!;
                          _wholesaler.password = value;
                          // _wholesaler.confirmPassword = value;
                        },
                      ),
                      SizedBox(height: 24),
                      _buildSubmitButton(),
                      _buildLoginLink(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageUploader(
      String title, String imagePath, Function(String) onImagePicked) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Center(
          child: Stack(
            children: [
              ImagePreview(imagePath: imagePath),
              Positioned(
                right: 0,
                bottom: 0,
                child: SizedBox(
                  height: 26,
                  width: 26,
                  child: RawMaterialButton(
                    elevation: 5,
                    fillColor: Theme.of(context).primaryColor,
                    shape: const CircleBorder(),
                    onPressed: () async {
                      final path = await MyAlertDialog.imagePickerForAuth(context);
                      if (path != null && mounted) onImagePicked(path);
                    },
                    child: const Icon(Icons.add_a_photo,
                        size: 14, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _submitForm,
        child: _isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : const Text('تسجيل الحساب'),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        const Text('لديك حساب بالفعل؟'),
        TextButton(
          onPressed: () =>
              Navigator.popAndPushNamed(context, RouteName.logInScreen),
          child: const Text('تسجيل الدخول'),
        ),
      ],
    );
  }
}

class EmailValidator {
  static bool validateEmail(String email) {
    // final emailReg = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    final emailReg = RegExp('r');
    return emailReg.hasMatch(email);
  }
}
