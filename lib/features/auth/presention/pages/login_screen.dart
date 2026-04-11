import 'package:flutter/material.dart';
import 'package:project_bander/modules/layout/home.dart';

// --- استدعاء شاشات التطبيق ---
import '../../../../api/ api_handler.dart';
import 'signup_screen.dart';

import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            // --- الهيدر العلوي ---
            Container(
              height: 150,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "قطاري – Trainy",
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Image.asset(
                    "assets/images/logo_img/ion_train-sharp.png",
                    height: 45,
                  ),
                ],
              ),
            ),

            // --- القسم السفلي الأبيض ---
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(45),
                    topRight: Radius.circular(45),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // استبدل الجزء الخاص بكلمة تسجيل الدخول بهذا الكود
                      Align(
                        alignment: Alignment.centerRight, // لنقل النص لليمين
                        child: Text(
                          "تسجيل الدخول",
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),

                      _buildInputLabel("البريد الالكتروني"),
                      _buildInputField(
                        hint: "ادخل بريدك الالكتروني",
                        icon: Icons.email,
                        isPass: false,
                      ),

                      const SizedBox(height: 20),

                      _buildInputLabel("كلمة المرور"),
                      _buildInputField(
                        hint: "ادخل كلمة المرور",
                        icon: Icons.lock,
                        isPass: true,
                      ),

                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const forgot_password_screen(),
                              ),
                            );
                          },
                          child: const Text(
                            "هل نسيت كلمة المرور؟",
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              color: Colors.indigo,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // زر متابعة
                      SizedBox(
                        width: double.infinity,
                        height: 60,
                        child: ElevatedButton(
                          onPressed: () async {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              Home.route,
                                  (route) => false, // بيمسح الصفحات اللي فاتت عشان يظهر البوتوم بار كأنك لسه داخل
                              arguments: 4,     // رقم 3 هو الـ Index بتاع صفحة "تذاكري" في الـ list بتاعتك
                            );
                            // Navigator.pushReplacementNamed(context, Home.route);
                            final apiService = ApiService();

                            final result = await apiService.login(
                              email: 'Mahmoud@gnail',
                              password: 'P@\$\$w0rd',
                            );

                            if (result['success']) {
                              print('Login successful: ${result['data']}');
                            } else {
                              print('Login failed: ${result['message']}');
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(35),
                            ),
                          ),
                          child: const Text(
                            "متابعة",
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // --- استخدام ميثود الـ Divider الجديدة بالـ Container ---
                      _dividerWithContainers(),

                      const SizedBox(height: 25),

                      // أيقونات التواصل الاجتماعي
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _socialIcon("assets/images/icons/facebook.png"),
                          const SizedBox(width: 20),
                          _socialIcon("assets/images/icons/google.png"),
                          const SizedBox(width: 20),
                          _socialIcon("assets/images/icons/instagram.png"),
                        ],
                      ),

                      const SizedBox(height: 40),

                      // إنشاء حساب
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "ليس لديك حساب؟ ",
                            style: TextStyle(fontFamily: 'Cairo', fontSize: 14),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const signup_screen(),
                                ),
                              );
                            },
                            child: const Text(
                              "انشاء حساب",
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputLabel(String text) => Align(
    alignment: Alignment.centerRight,
    child: Padding(
      padding: const EdgeInsets.only(right: 10, bottom: 5),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 24,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
  );

  Widget _buildInputField({
    required String hint,
    required IconData icon,
    bool isPass = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEEEEEE),
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextField(
        obscureText: isPass ? _isPasswordHidden : false,
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 15,
            horizontal: 20,
          ),
          hintText: hint,
          hintStyle: const TextStyle(
            fontFamily: 'Cairo',
            color: Colors.grey,
            fontSize: 15,
          ),
          prefixIcon: Icon(icon, color: Colors.black),
          suffixIcon: isPass
              ? IconButton(
                  icon: Icon(
                    _isPasswordHidden ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: () =>
                      setState(() => _isPasswordHidden = !_isPasswordHidden),
                )
              : null,
        ),
      ),
    );
  }

  // --- الميثود الجديدة باستخدام Container ---
  Widget _dividerWithContainers() => Row(
    children: [
      Expanded(
        child: Container(
          height: 1.2, // سمك الخط
          margin: const EdgeInsets.only(
            left: 15,
            right: 10,
          ), // مسافة من حافة الشاشة ومن النص
          color: Color(0xffd9d9d9), // لون رمادي واضح
        ),
      ),
      const Text(
        "او سجل باستخدام",
        style: TextStyle(
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w700,
          fontSize: 18,
          color: Colors.black,
        ),
      ),
      Expanded(
        child: Container(
          height: 1.2, // سمك الخط
          margin: const EdgeInsets.only(
            left: 10,
            right: 15,
          ), // مسافة من النص ومن حافة الشاشة
          color: Color(0xffd9d9d9), // لون رمادي واضح
        ),
      ),
    ],
  );

  Widget _socialIcon(String imagePath) => Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: Colors.grey[300]!),
    ),
    child: Image.asset(imagePath, width: 35, height: 35),
  );
}
