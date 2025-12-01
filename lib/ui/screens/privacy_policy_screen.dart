import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('سياسة الخصوصية'),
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
                'سياسة الخصوصية',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'نشكرك على استخدام تطبيق "سوق المدينة". نحن ملتزمون بحماية خصوصيتك وضمان حماية بياناتك الشخصية. تُوضح سياسة الخصوصية هذه كيف نقوم بجمع واستخدام وحماية بياناتك.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'جمع البيانات',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'نقوم بجمع البيانات التي تُقدمها طواعية عند التسجيل في التطبيق أو عند استخدام خدماتنا. تشمل البيانات التي نجمعها الاسم، البريد الإلكتروني، رقم الهاتف، العنوان، وتفاصيل الدفع.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'استخدام البيانات',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'نستخدم البيانات التي نجمعها لتحسين خدماتنا وتقديم تجربة أفضل للمستخدم. قد نستخدم بياناتك للتواصل معك، معالجة الطلبات، وإرسال تحديثات ومعلومات حول المنتجات والخدمات.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'حماية البيانات',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'نحن نتخذ الإجراءات اللازمة لحماية بياناتك من الوصول غير المصرح به أو التعديل أو الكشف غير القانوني. نستخدم تقنيات الأمان المناسبة لتأمين بياناتك.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'حقوقك',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'لديك الحق في الوصول إلى بياناتك الشخصية وتحديثها وحذفها. إذا كنت ترغب في ممارسة هذه الحقوق، يرجى التواصل معنا عبر البريد الإلكتروني المدون في تطبيقنا.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'تغييرات في سياسة الخصوصية',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'قد نقوم بتحديث سياسة الخصوصية من وقت لآخر. سنقوم بإعلامك بأي تغييرات مهمة عن طريق نشر النسخة الجديدة من سياسة الخصوصية في التطبيق.',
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
                'إذا كان لديك أي استفسارات أو أسئلة حول سياسة الخصوصية، يمكنك الاتصال بنا عبر البريد الإلكتروني abunasseralotaini@gmail.com أو عبر تفاصيل الاتصال المتوفرة في تطبيقنا.',
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
