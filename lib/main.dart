import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies/core/routes/app_routes.dart';
import 'package:movies/core/routes/page_route_name.dart';
import 'package:movies/core/theme/theme_manager.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/cache/cashe_helper.dart';
import 'core/di/di.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // تهيئة Firebase
  configureDependencies(); // تهيئة التبعيات
  await CacheHelper.init(); // تهيئة CacheHelper

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 793),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          theme: AppThemeManager.appTheme, // تخصيص الثيم
          title: 'Movie', // عنوان التطبيق
          debugShowCheckedModeBanner: false, // إخفاء الشعار الخاص بـ Flutter في وضع التصحيح

          initialRoute: PageRouteName.splashView, // تعيين الصفحة الأولية
          onGenerateRoute: AppRoutes.onGenerateRoute, // تخصيص توليد المسارات
        );
      },
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // دالة لتسجيل الدخول
  Future<void> _signIn() async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: _emailController.text,
        password: _passwordController.text,
      );
      print('تم تسجيل الدخول بنجاح!'); // طباعة نجاح تسجيل الدخول

      // انتقل إلى الصفحة التالية بعد تسجيل الدخول بنجاح
      Navigator.pushReplacementNamed(context, PageRouteName.bottomBar);
    } on FirebaseAuthException catch (e) {
      print('حدث خطأ أثناء تسجيل الدخول: ${e.message}');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('حدث خطأ: ${e.message}')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تسجيل الدخول'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'البريد الإلكتروني'),
            ),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'كلمة المرور'),
              obscureText: true, // إخفاء كلمة المرور
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _signIn, // تنفيذ دالة تسجيل الدخول عند الضغط على الزر
              child: const Text('تسجيل الدخول'),
            ),
          ],
        ),
      ),
    );
  }
}
