import 'package:flutter/material.dart';
import 'login_screen.dart';

class signup_screen extends StatefulWidget {
  const signup_screen({super.key});

  @override
  State<signup_screen> createState() => _signup_screenState();
}

class _signup_screenState extends State<signup_screen> {
  bool _isPasswordHidden = true;
  bool _isConfirmPasswordHidden = true;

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
              height: 130,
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
            // --- القسم الأبيض ---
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
                    children: [
                      const SizedBox(height: 20),

                      // حقول الاسم الأول والأخير
                      Row(
                        children: [
                          Expanded(child: _buildFieldLabel("الاسم الأول")),
                          const SizedBox(width: 15),
                          Expanded(child: _buildFieldLabel("الاسم الأخير")),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(child: _buildSmallInput("الاسم الأول")),
                          const SizedBox(width: 15),
                          Expanded(child: _buildSmallInput("الاسم الأخير")),
                        ],
                      ),

                      const SizedBox(height: 15),
                      _buildFieldLabel("البريد الالكتروني"),
                      _buildFullInput(
                        hint: "ادخل بريدك الالكتروني",
                        icon: Icons.email,
                        keyboardType: TextInputType.emailAddress,
                      ),

                      const SizedBox(height: 15),
                      _buildFieldLabel("رقم الهاتف"),
                      _buildFullInput(
                        hint: "ادخل رقم هاتفك",
                        icon: Icons.phone_android,
                        keyboardType: TextInputType.phone,
                      ),

                      const SizedBox(height: 15),
                      _buildFieldLabel("كلمة المرور"),
                      _buildFullInput(
                        hint: "ادخل كلمة المرور",
                        icon: Icons.lock,
                        isPass: true,
                        isHidden: _isPasswordHidden,
                        onToggle: () => setState(
                          () => _isPasswordHidden = !_isPasswordHidden,
                        ),
                        keyboardType: TextInputType.text,
                      ),

                      const SizedBox(height: 15),
                      _buildFieldLabel("تأكيد كلمة المرور"),
                      _buildFullInput(
                        hint: "ادخل تأكيد المرور",
                        icon: Icons.lock,
                        isPass: true,
                        isHidden: _isConfirmPasswordHidden,
                        onToggle: () => setState(
                          () => _isConfirmPasswordHidden =
                              !_isConfirmPasswordHidden,
                        ),
                        keyboardType: TextInputType.text,
                      ),

                      const SizedBox(height: 35),

                      // زر إنشاء حساب
                      SizedBox(
                        width: double.infinity,
                        height: 60,
                        child: ElevatedButton(
                          onPressed: () async {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),

                            );
                            // final result = await apiService.register(
                            //   name: 'Mohamed',
                            //   email: 'Mohamed@gnail',
                            //   password: 'P@\$\$w0rd',
                            //   phone: '012345678',
                            // );
                            //
                            // if (result['success']) {
                            //   print('Registered successfully: ${result['data']}');
                            // } else {
                            //   print('Registration failed: ${result['message']}');
                            // }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(35),
                            ),
                          ),
                          child: const Text(
                            "انشاء حساب",
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                      const Text(
                        "بالتسجيل، فإنك توافق على سياسة الاستخدام وإشعار الخصوصية.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 12,
                          color: Color(0xff383434),
                          fontWeight: FontWeight.w500,
                        ),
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

  // ميثود بناء تسمية الحقول (Labels)
  Widget _buildFieldLabel(String label) => Align(
    alignment: Alignment.centerRight,
    child: Padding(
      padding: const EdgeInsets.only(right: 10, bottom: 5),
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );

  // ميثود الحقول الصغيرة (الاسم)
  Widget _buildSmallInput(String hint) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 15),
    decoration: BoxDecoration(
      color: const Color(0xFFEEEEEE),
      borderRadius: BorderRadius.circular(25),
    ),
    child: TextField(
      keyboardType: TextInputType.text,
      style: const TextStyle(fontFamily: 'Cairo', fontSize: 14),
      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: hint,
        hintStyle: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 14,
          color: Colors.grey,
        ),
      ),
    ),
  );

  // ميثود الحقول الكاملة مع الأيقونات المحدثة
  Widget _buildFullInput({
    required String hint,
    required IconData icon,
    bool isPass = false,
    bool? isHidden,
    VoidCallback? onToggle,
    TextInputType keyboardType = TextInputType.text,
  }) => Container(
    decoration: BoxDecoration(
      color: const Color(0xFFEEEEEE),
      borderRadius: BorderRadius.circular(30),
    ),
    child: TextField(
      keyboardType: keyboardType,
      obscureText: isPass ? (isHidden ?? true) : false,
      style: const TextStyle(fontFamily: 'Cairo', fontSize: 15),
      decoration: InputDecoration(
        border: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 15,
          horizontal: 20,
        ),
        hintText: hint,
        hintStyle: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 16,
          color: Colors.grey,
        ),
        // الأيقونة الأساسية أصبحت في اليسار لتطابق شاشة الدخول
        prefixIcon: Icon(icon, color: Colors.black),
        // أيقونة العين أصبحت في اليمين
        suffixIcon: isPass
            ? IconButton(
                icon: Icon(
                  (isHidden ?? true) ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                ),
                onPressed: onToggle,
              )
            : null,
      ),
    ),
  );
}
