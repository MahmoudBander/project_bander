import 'package:flutter/material.dart';
import 'package:project_bander/features/auth/presention/pages/login_screen.dart';
import 'package:project_bander/modules/layout/tabs/setting/help_center_screen.dart';
import 'package:project_bander/modules/layout/tabs/setting/settings_screen.dart';
import '../../../core/theme/app_color.dart';
import '../../widget/row_widget.dart';
import 'home_tab.dart';


class ProfileTab extends StatefulWidget {
  static const route = "profile";

  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(12, 89, 0, 0),
              child: IconButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, HomeTab.route);
                },
                icon: Icon(Icons.chevron_left, size: 40),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(70, 85, 50, 0),
              child: Text(
                "الملف الشخصي ",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  fontFamily: "Cairo",
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        Container(
          height: 2,
          width: double.infinity,
          color: AppColor.grey,
        ),
        SizedBox(height: 20),
        Stack(
          children: [
            ClipOval(
              child: Image.asset(
                "assets/images/onboarding_img/bander.jpg",
                width: 120,
                height: 120,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        Text(
          "محمود بندر",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
        Text(
          "bandermahmoud3@gmail.com",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Colors.grey,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50,vertical: 40),
          child: Container(
            height: 2,
            width: double.infinity,
            color: AppColor.grey,
          ),
        ),
        RowWidget(
          onTap: (){},
          title: "مدير كلمة المرور",
          icon: Icons.lock,
        ),
        SizedBox(height: 10,),
        RowWidget(
          onTap: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> SettingsScreen()));

          },
          title: "إعدادات",
          icon: Icons.settings,
        ),
        SizedBox(height: 10,),
        RowWidget(
          onTap: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> HelpCenterScreen()));

          },
          title: "مركز المساعدة",
          icon: Icons.help,
        ),
        SizedBox(height: 10,),
        RowWidget(
          onTap: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginScreen()));
          },
          title: "تسجيل الخروج",
          icon: Icons.logout_outlined,
        ),
      ],
    );
  }
}
