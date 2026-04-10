import 'package:flutter/material.dart';
import 'package:project_bander/features/auth/presention/pages/login_screen.dart';

import '../../../core/theme/app_color.dart';
import '../../layout/home.dart';

class MyCustomDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      // استخدام Directionality لضمان ظهور القائمة من اليمين لليسار
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // 1. الجزء العلوي (الأسود)
            Container(
              padding: const EdgeInsets.only(top: 60, right: 40, bottom: 20),
              color: Colors.black,
              child: Padding(
                padding: const EdgeInsets.only(left: 20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage(
                        'assets/images/onboarding_img/bander.jpg',
                      ), // ضع رابط أو مسار الصورة
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      "محمود بندر",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        fontFamily: "Cairo",
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "+20 1119361863",
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Cairo",
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 2. قسم الحسابات
            SizedBox(height: 10),
            ListTile(
              leading: Stack(
                children: [
                  const CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage(
                      'assets/images/onboarding_img/bander.jpg',
                    ), // ضع رابط أو مسار الصورة
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
              title: const Text(
                "محمود بندر",
                style: TextStyle(fontSize: 24,
                  fontWeight: FontWeight.w700,
                  fontFamily: "Cairo",),
              ),
              onTap: () {
                // حدث عند الضغط على الحساب الحالي
              },
            ),
            ListTile(
              leading: const Icon(Icons.add, color: Color(0xff817c7c)),
              title: const Text(
                "اضافة حساب",
                style: TextStyle(color: Color(0xff817c7c),fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: "Cairo",),
              ),
              onTap: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
              },
            ),

            const Divider(thickness: 1,color: Color(0xffc2bcbc)),

            // 3. قائمة التنقل
            _buildDrawerItem(
              icon: Icons.account_circle_outlined,
              title: "الملف الشخصي",
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Home.route,
                      (route) => false, // بيمسح الصفحات اللي فاتت عشان يظهر البوتوم بار كأنك لسه داخل
                  arguments: 0,     // رقم 3 هو الـ Index بتاع صفحة "تذاكري" في الـ list بتاعتك
                );
              },
            ),
            _buildDrawerItem(
              icon: Icons.notifications_outlined,
              title: "الاشعارات",
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Home.route,
                      (route) => false, // بيمسح الصفحات اللي فاتت عشان يظهر البوتوم بار كأنك لسه داخل
                  arguments: 1,     // رقم 3 هو الـ Index بتاع صفحة "تذاكري" في الـ list بتاعتك
                );
              },
            ),
            _buildDrawerItem(
              icon: Icons.help_center,
              title: "مساعدة",
              onTap: () {},
            ),
            _buildDrawerItem(
              icon: Icons.settings,
              title: "الاعدادات",
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  // دالة مساعدة لإنشاء عناصر القائمة بشكل أنظف
  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Color(0xff605e5e)),
      title: Text(
        title,
        style: const TextStyle(color: Color(0xff605e5e),fontSize: 16,
          fontWeight: FontWeight.w600,
          fontFamily: "Cairo",),
      ),
      onTap: onTap,
    );
  }
}
