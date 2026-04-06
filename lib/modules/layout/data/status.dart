import 'package:flutter/material.dart';
import 'package:project_bander/modules/layout/data/veriflcation.dart';
import '../../../core/theme/app_color.dart';
import '../../widget/card_status.dart';
import '../home.dart';

class Status extends StatefulWidget {
  static const route = "Status";

  const Status({super.key});

  @override
  State<Status> createState() => _StatusState();
}

class _StatusState extends State<Status> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, Home.route);
                    },
                    child: Text(
                      "تخطي",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        fontFamily: "Cairo",
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              "هل انت مؤهل  الحصول علي خصم ؟",
              style: TextStyle(
                fontFamily: "Cairo",
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "بعض الفئات تحصل علي تخفيضات خاصه علي التذاكر",
              style: TextStyle(
                fontFamily: "Cairo",
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 20),

            CardStatus(
              status: "تذاكر الاطفال",
              detals: "خصم يصل ل 50% | الاطفال دون 16 سنة",
            ),
            CardStatus(
              status: "كبار السن",
              detals: "خصم يصل ل50%  لمن هم فوق 60 سنه",
            ),
            CardStatus(
              status: "مجند بالخدمة العسكرية",
              detals: "التذكرة مجانية",
            ),
            CardStatus(
              status: "من ذوي الاحتياجات الخاصة",
              detals: "التذكرة مجانية",
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, Veriflcation.route);

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF121212),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 5,
                  ),
                  child: const Text(
                    "متابعه",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontFamily: "Cairo",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}
