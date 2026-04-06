import 'package:flutter/material.dart';
import 'package:project_bander/modules/layout/data/status.dart';

class PassengerData extends StatefulWidget {
  static const route = "passengerData";
  const PassengerData({super.key});

  @override
  State<PassengerData> createState() => _PassengerDataState();
}

class _PassengerDataState extends State<PassengerData> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // الهيدر (العنوان وزر الرجوع)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios_new, size: 20, color: Colors.black),
                  ),
                  const Expanded(
                    child: Text(
                      "بيانات الركاب",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontFamily: "Cairo",
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 40), // لموازنة زر الرجوع
                ],
              ),
            ),
            SizedBox(height: 10,),
            const Divider(height: 1, thickness: 1),
            const SizedBox(height: 60),

            // حقل الاسم بالكامل
            buildReadOnlyField(
              label: "الاسم بالكامل",
              value: "ريم احمد محمد",
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 40),

            // حقل الرقم القومي
            buildReadOnlyField(
              label: "الرقم القومي",
              value: "47840677828923",
              icon: Icons.badge_outlined,
            ),
            const SizedBox(height: 40),

            // حقل تاريخ الميلاد
            buildReadOnlyField(
              label: "تاريخ الميلاد",
              value: "15 \\ 03 \\ 2000",
              icon: Icons.calendar_month_outlined,
            ),

            // const Spacer(),

            // زر متابعه
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, Status.route);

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
          ],
        ),
      ),
    );
  }

  // الويدجت المسؤولة عن شكل الحقول في الصورة
  Widget buildReadOnlyField({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // الإطار الرئيسي مع الظل الخفيف
          Container(
            width: double.infinity,
            height: 65,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.grey.shade300, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 10,
                  offset: const Offset(5, 5),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                Icon(icon, color: Colors.grey.shade500, size: 28),
                const Spacer(),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.grey.shade600,
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          // العنوان (Label) الذي يقطع الخط
          Positioned(
            top: -20,
            right: 20,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 24,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}