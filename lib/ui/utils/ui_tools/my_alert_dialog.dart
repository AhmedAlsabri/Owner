// import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:owner/core/repositories/wholesaler_repository.dart';
import 'package:owner/ui/routes/route_name.dart';
import 'package:provider/provider.dart';

import '../../../core/view_models/product_upload_image_provider.dart';

class MyAlertDialog {
  // Remove item dialog
  static void removeItem(BuildContext context, VoidCallback onRemove) {
    _showDialog(
      context: context,
      title: 'إزالة العنصر',
      content: 'هل أنت متأكد أنك تريد إزالة هذا المنتج من سلة التسوق؟',
      confirmText: 'إزالة',
      onConfirm: onRemove,
    );
  }

  // Clear cart dialog
  static void clearCart(BuildContext context, VoidCallback onClear) {
    _showDialog(
      context: context,
      title: 'تفريغ السلة',
      content: 'هل أنت متأكد أنك تريد تفريغ سلة التسوق بالكامل؟',
      confirmText: 'تفريغ',
      onConfirm: onClear,
    );
  }

  // Generic dialog
  static Future<void> _showDialog({
    required BuildContext context,
    required String title,
    required String content,
    required String confirmText,
    required VoidCallback onConfirm,
  }) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          title.toUpperCase(),
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontWeight: FontWeight.bold,
            fontFamily: 'Cairo',
          ),
        ),
        content: Text(
          content,
          style: const TextStyle(fontFamily: 'Cairo'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'إلغاء'.toUpperCase(),
              style: const TextStyle(fontFamily: 'Cairo'),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            child: Text(
              confirmText.toUpperCase(),
              style: const TextStyle(fontFamily: 'Cairo'),
            ),
          ),
        ],
      ),
    );
  }

  // Sign out dialog
  static Future<void> signOut(BuildContext context) async {
    bool isLoading = false;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: Text(
              'تسجيل الخروج'.toUpperCase(),
              style: TextStyle(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
            ),
            content: isLoading
                ? const SizedBox(
                    height: 50,
                    child: Center(child: CircularProgressIndicator()),
                  )
                : const Text(
                    'هل تريد تسجيل الخروج؟',
                    style: TextStyle(fontFamily: 'Cairo'),
                  ),
            actions: [
              if (!isLoading)
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'إلغاء'.toUpperCase(),
                    style: const TextStyle(fontFamily: 'Cairo'),
                  ),
                ),
              TextButton(
                onPressed: isLoading
                    ? null
                    : () async {
                        setState(() => isLoading = true);
                        try {
                          await Provider.of<WholesalerProvider>(context,
                                  listen: false)
                              .signOut(context);
                          Navigator.of(context).pushNamedAndRemoveUntil(
                            RouteName.logInScreen,
                            (route) => false,
                          );
                        } catch (error) {
                          setState(() => isLoading = false);
                        }
                      },
                child: Text(
                  isLoading ? '' : 'تسجيل الخروج'.toUpperCase(),
                  style: const TextStyle(fontFamily: 'Cairo'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // Discard changes dialog
  static Future<bool?> showDiscardDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'تجاهل التغييرات؟',
          style: TextStyle(fontFamily: 'Cairo'),
        ),
        content: const Text(
          'لديك تغييرات غير محفوظة. هل تريد تجاهلها؟',
          style: TextStyle(fontFamily: 'Cairo'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              'إلغاء',
              style: TextStyle(fontFamily: 'Cairo'),
            ),
          ),
          TextButton(
            onPressed: () {
              Provider.of<ImageListProductUpload>(context, listen: false)
                  .clear();
              Navigator.pop(context, true);
            },
            child: const Text(
              'تجاهل',
              style: TextStyle(fontFamily: 'Cairo'),
            ),
          ),
        ],
      ),
    );
  }

  // Image picker dialog
  static Future<dynamic> imagePicker(BuildContext context) async {
    return showDialog(
      context: context,
      builder: (context) => const ImagePickerDialog(),
    );
  }

  // Image picker for auth dialog
  static Future<dynamic> imagePickerForAuth(BuildContext context) async {
    return showDialog(
      context: context,
      builder: (context) => const ImagePickerDialogForAuth(),
    );
  }

  // Connection error dialog
  static Future<void> connectionError(BuildContext context) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'خطأ في الاتصال'.toUpperCase(),
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontWeight: FontWeight.bold,
            fontFamily: 'Cairo',
          ),
        ),
        content: const Text(
          'يبدو أن هناك مشكلة في اتصال الإنترنت. يرجى التحقق من الاتصال والمحاولة مرة أخرى.',
          style: TextStyle(fontFamily: 'Cairo'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'حسناً',
              style: TextStyle(fontFamily: 'Cairo'),
            ),
          ),
        ],
      ),
    );
  }

  // Error dialog
  static Future<void> error(BuildContext context, String errorText) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'خطأ'.toUpperCase(),
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontWeight: FontWeight.bold,
            fontFamily: 'Cairo',
          ),
        ),
        content: Text(
          errorText,
          style: const TextStyle(fontFamily: 'Cairo'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'حسناً',
              style: TextStyle(fontFamily: 'Cairo'),
            ),
          ),
        ],
      ),
    );
  }
}

class ImagePickerDialog extends StatefulWidget {
  const ImagePickerDialog({super.key});

  @override
  State<ImagePickerDialog> createState() => _ImagePickerDialogState();
}

class _ImagePickerDialogState extends State<ImagePickerDialog> {
  Future<void> _pickImage(ImageSource source) async {
    final pickedImage = await ImagePicker().pickImage(source: source);
    if (pickedImage != null && mounted) {
      Navigator.pop(context, pickedImage.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        'اختر خيارًا'.toUpperCase(),
        style: TextStyle(
          color: Theme.of(context).primaryColor,
          fontWeight: FontWeight.bold,
          fontFamily: 'Cairo',
        ),
      ),
      content: SingleChildScrollView(
        child: ListBody(
          children: [
            ListTile(
              onTap: () => _pickImage(ImageSource.camera),
              leading:
                  Icon(Icons.camera, color: Theme.of(context).primaryColor),
              title: const Text(
                'الكاميرا',
                style: TextStyle(fontFamily: 'Cairo'),
              ),
            ),
            ListTile(
              onTap: () => _pickImage(ImageSource.gallery),
              leading: Icon(Icons.photo, color: Theme.of(context).primaryColor),
              title: const Text(
                'المعرض',
                style: TextStyle(fontFamily: 'Cairo'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ImagePickerDialogForAuth extends StatefulWidget {
  const ImagePickerDialogForAuth({super.key});

  @override
  State<ImagePickerDialogForAuth> createState() =>
      _ImagePickerDialogForAuthState();
}

class _ImagePickerDialogForAuthState extends State<ImagePickerDialogForAuth> {
  Future<void> _pickImage(ImageSource source) async {
    final pickedImage = await ImagePicker().pickImage(source: source);
    if (pickedImage != null && mounted) {
      Navigator.pop(context, pickedImage.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        'اختر خيارًا'.toUpperCase(),
        style: TextStyle(
          color: Theme.of(context).primaryColor,
          fontWeight: FontWeight.bold,
          fontFamily: 'Cairo',
        ),
      ),
      content: SingleChildScrollView(
        child: ListBody(
          children: [
            ListTile(
              onTap: () => _pickImage(ImageSource.camera),
              leading:
                  Icon(Icons.camera, color: Theme.of(context).primaryColor),
              title: const Text(
                'الكاميرا',
                style: TextStyle(fontFamily: 'Cairo'),
              ),
            ),
            ListTile(
              onTap: () => _pickImage(ImageSource.gallery),
              leading: Icon(Icons.photo, color: Theme.of(context).primaryColor),
              title: const Text(
                'المعرض',
                style: TextStyle(fontFamily: 'Cairo'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
