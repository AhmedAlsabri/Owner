import 'package:flutter/material.dart';
import 'package:owner/core/repositories/wholesaler_repository.dart';
import 'package:owner/ui/routes/route_name.dart';
import 'package:owner/ui/screens/home.dart';
import 'package:owner/ui/utils/ui_tools/my_alert_dialog.dart';
import 'package:provider/provider.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  HomeScreen HomeScreens = HomeScreen();
  late FocusNode _passwordNode;
  late FocusNode _emailFocusNode;
  late TextEditingController emailController;
  final _formKey = GlobalKey<FormState>();

  late String _password;
  bool _wrongEmailorPassword = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _passwordNode = FocusNode();
    _emailFocusNode = FocusNode();
    emailController = TextEditingController();
  }

  @override
  void dispose() {
    _passwordNode.dispose();
    _emailFocusNode.dispose();
    emailController.dispose();
    super.dispose();
  }

  void _submitForm() async {
    final isValid = _formKey.currentState!.validate();
    FocusScope.of(context).unfocus();
    setState(() => _wrongEmailorPassword = false);
    if (isValid) {
      final authProvider =
          Provider.of<WholesalerProvider>(context, listen: false);
      _formKey.currentState!.save();
      setState(() => _isLoading = true);

      await authProvider
          .signIn(email: emailController.text, password: _password)
          .then((_) {
        if (authProvider.isLoggedIn) {
          Navigator.of(context).pushNamedAndRemoveUntil(
            RouteName.bottomBarScreen,
            (Route<dynamic> route) => false,
          );
        }
      }).catchError((e) {
        if (e.toString().contains('wrong-password') ||
            e.toString().contains('user-not-found')) {
          setState(() => _wrongEmailorPassword = true);
        } else if (e.toString().toLowerCase().contains('network')) {
          MyAlertDialog.connectionError(context);
        } else {
          MyAlertDialog.error(context, e.message.toString());
        }
      }).whenComplete(() {
        setState(() => _isLoading = false);
      });
    }
  }

  void _googleSignIn() async {
    setState(() => _isLoading = true);
    final authProvider =
        Provider.of<WholesalerProvider>(context, listen: false);
    await authProvider.googleSignIn().then((_) {
      Navigator.of(context).pushNamedAndRemoveUntil(
        RouteName.bottomBarScreen,
        (Route<dynamic> route) => false,
      );
    }).whenComplete(() => setState(() => _isLoading = false));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: Container(
          margin: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                // App Logo
                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    Icon(
                      Icons.shopping_bag_rounded,
                      size: 32,
                      color: Theme.of(context).primaryColor,
                    ),
                    const Text(
                      ' سوق المدينة',
                      style: TextStyle(fontSize: 22),
                    )
                  ],
                ),
                // عرض رسالة الخطأ في حالة تسجيل الدخول الفاشل
                Container(
                  height: 65,
                  padding: const EdgeInsets.only(top: 14),
                  child: _wrongEmailorPassword
                      ? const Text(
                          'البريد الإلكتروني أو كلمة المرور التي أدخلتها غير صحيحة. يرجى التحقق والمحاولة مرة أخرى',
                          style: TextStyle(color: Colors.redAccent),
                          textDirection: TextDirection.rtl,
                        )
                      : null,
                ),
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // حقل البريد الإلكتروني
                      TextFormField(
                        controller: emailController,
                        focusNode: _emailFocusNode,
                        decoration: const InputDecoration(
                          labelText: 'البريد الإلكتروني',
                          hintText: 'أدخل بريدك الإلكتروني',
                          border: OutlineInputBorder(),
                        ),
                        textDirection: TextDirection.rtl,
                        validator: (value) {
                          // if (value == null || value.isEmpty) {
                          //   return 'يرجى إدخال بريد إلكتروني';
                          // }
                          //  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                          // if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                          //       .hasMatch(value)) {
                          //     return 'يرجى إدخال بريد إلكتروني صحيح';
                          //   }
                          return null;
                        },
                        onSaved: (value) {
                          // لا نقوم بتخزين البريد الإلكتروني في نموذج Wholesaler هنا
                        },
                      ),
                      const SizedBox(height: 16),
                      // حقل كلمة المرور
                      TextFormField(
                        focusNode: _passwordNode,
                        decoration: const InputDecoration(
                          labelText: 'كلمة المرور',
                          hintText: 'أدخل كلمة المرور',
                          border: OutlineInputBorder(),
                        ),
                        obscureText: true,
                        textDirection: TextDirection.rtl,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'يرجى إدخال كلمة المرور';
                          }
                          if (value.length < 6) {
                            return 'يجب أن تكون كلمة المرور على الأقل 6 أحرف';
                          }
                          return null;
                        },
                        onSaved: (value) => _password = value!,
                      ),
                      const SizedBox(height: 16),
                      // زر "نسيت كلمة المرور؟"
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              RouteName.forgotPasswordScreen,
                            );
                          },
                          child: Text(
                            'هل نسيت كلمة المرور؟',
                            style: TextStyle(
                              color: Theme.of(context).primaryColor,
                            ),
                            textDirection: TextDirection.rtl,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // زر تسجيل الدخول
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _submitForm,
                          child: _isLoading
                              ? CircularProgressIndicator(
                                  color: Theme.of(context).primaryColor,
                                )
                              : const Text(
                                  style: TextStyle(fontSize: 20),
                                  'تسجيل الدخول'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Expanded(child: Divider(thickness: 1)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        'أو',
                        style: Theme.of(context).textTheme.titleSmall,
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                    const Expanded(child: Divider(thickness: 1)),
                  ],
                ),
                const SizedBox(height: 16),
                // زر تسجيل الدخول باستخدام Google
                _loginWithButton(
                  onPressed: () {
                    Navigator.popAndPushNamed(
                        context, RouteName.bottomBarScreen);
                    // Navigator.popAndPushNamed(context, RouteName.signUpScreen);
                  }, //_googleSignIn,
                  icon: Icons.g_mobiledata,
                  title: ' ليس لديك حساب؟  ',
                ),
                const SizedBox(height: 16),
                // زر الانتقال إلى شاشة التسجيل
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'ليس لديك حساب؟ ',
                      style: TextStyle(fontSize: 20),
                      textDirection: TextDirection.rtl,
                    ),
                    TextButton(
                      // style:ButtonStyle(fontSize:20),
                      onPressed: () {
                        Navigator.popAndPushNamed(
                            context, RouteName.signUpScreen);
                      },
                      //         onPressed: () {

                      //   Navigator.of(context)
                      //       .push(MaterialPageRoute(builder: (context)=>ProductDetailScreen()));
                      //       // (RouteName.updateUserInfo, arguments: wholesaler);
                      // },
                      child: const Text(
                          style: TextStyle(fontSize: 20), 'سجل الآن'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _loginWithButton({
    required Function() onPressed,
    required IconData icon,
    required String title,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).cardColor,
          elevation: 0.6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon),
            const SizedBox(width: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyLarge,
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
      ),
    );
  }
}
