import 'package:flutter/material.dart';
import 'package:owner/core/repositories/wholesaler_repository.dart';
import 'package:owner/ui/constants/app_constants.dart';
import 'package:owner/ui/utils/ui_tools/my_border.dart';
import 'package:provider/provider.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  bool _isLoading = false;
  String _noticeText = '';
  String _email = '';
  final _formKey = GlobalKey<FormState>();
  void _submitForm() async {
    final isValid = _formKey.currentState!.validate();
    if (isValid) {
      _formKey.currentState!.save();
      setState(() => _isLoading = true);
      final authProvider = Provider.of<WholesalerProvider>(context, listen: false);
      await authProvider
          .resetPassword(email: _email)
          .then((value) => setState(() {
                _noticeText =
                    'تم ارسال رمز التحقق الى ايميلك الخاص . من فضلك قم بالتحقق من ايميلك';
              }))
          .catchError((e) => setState(() => _noticeText = e.message))
          .whenComplete(() => setState(() => _isLoading = false));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تغيير كلمة السر'),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: Container(
        margin: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: TextFormField(
                  key: const ValueKey('Email'),
                  validator: (value) => value!.isEmpty || !value.contains('@')
                      ? 'من فضلك ادخل ايميل صالح'
                      : null,
                  maxLines: 1,
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(mEmailIcon),
                    labelText: 'Email',
                    contentPadding: const EdgeInsets.all(12),
                    border: const OutlineInputBorder(),
                    enabledBorder: MyBorder.outlineInputBorder(context),
                    filled: true,
                    fillColor: Theme.of(context).cardColor,
                  ),
                  onChanged: (_) => setState(() => _noticeText = ''),
                  onEditingComplete: _submitForm,
                  onSaved: (value) => _email = value!,
                ),
              ),

              // Reset button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => _submitForm(),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text('تغيير كلمة السر'),
                      ]),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Text(_noticeText),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
