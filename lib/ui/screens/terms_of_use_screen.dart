import 'package:flutter/material.dart';

class TermsOfUseScreen extends StatelessWidget {
  const TermsOfUseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('شروط الاستخدام'),
        centerTitle: true,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'شروط الاستخدام',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'مرحبًا بك في تطبيق "سوق المدينة". من خلال استخدام هذا التطبيق، فإنك توافق على الالتزام بالشروط والأحكام التالية. يرجى قراءة هذه الشروط بعناية قبل استخدام التطبيق.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'استخدام التطبيق',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'يجب استخدام تطبيق "سوق المدينة" للأغراض القانونية فقط ووفقًا لهذه الشروط والأحكام. يُحظر استخدام التطبيق لأي غرض غير قانوني أو غير مصرح به.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'حساب المستخدم',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'عند إنشاء حساب في تطبيق "سوق المدينة"، فإنك تتحمل المسؤولية الكاملة عن الحفاظ على سرية حسابك وكلمة المرور الخاصة بك. يجب عليك إخطارنا فورًا بأي استخدام غير مصرح به لحسابك.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'حقوق الملكية الفكرية',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'تعتبر جميع المحتويات والمواد المتاحة عبر تطبيق "سوق المدينة" ملكًا حصريًا لنا ومحميّة بموجب قوانين حقوق الملكية الفكرية. يُمنع نسخ أو تعديل أو توزيع أي جزء من المحتويات دون الحصول على إذن خطي منا.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'التعديلات على الشروط',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'نحتفظ بالحق في تعديل هذه الشروط والأحكام في أي وقت. سيتم إعلامك بأي تغييرات جوهرية من خلال نشر الشروط المعدلة في التطبيق. يُعتبر استمرار استخدامك للتطبيق بعد نشر التعديلات قبولًا لهذه التغييرات.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'إنهاء الاستخدام',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'نحتفظ بالحق في إنهاء أو تعليق وصولك إلى تطبيق "سوق المدينة" في أي وقت وبدون إشعار مسبق إذا كنت تخالف هذه الشروط والأحكام.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'الاتصال بنا',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'إذا كان لديك أي استفسارات أو أسئلة حول شروط الاستخدام، يمكنك الاتصال بنا عبر البريد الإلكتروني أو عبر تفاصيل الاتصال المتوفرة في تطبيقنا.',
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
