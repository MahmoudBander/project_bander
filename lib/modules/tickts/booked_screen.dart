import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_bander/modules/tickts/q_r_screen.dart';
import 'package:project_bander/modules/widget/trip_model.dart'; // استيراد الموديل لتعريف البيانات

class BookedScreen extends StatefulWidget {
  // تعريف البيانات المطلوبة لاستلامها من الصفحة السابقة (صفحة الدفع مثلاً)

  const BookedScreen({
    super.key,
  });

  @override
  State<BookedScreen> createState() => _BookedScreenState();
}

class _BookedScreenState extends State<BookedScreen> {
  @override
  void initState() {
    super.initState();

    // تشغيل مؤقت لمدة 3 ثوانٍ للانتقال التلقائي
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        // الانتقال لصفحة الـ QR مع استبدال الصفحة الحالية (pushReplacement)
        // لكي لا يتمكن المستخدم من العودة لصفحة "تم الحجز بنجاح" مرة أخرى
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => QRScreen(
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // الأيقونات التوضيحية للنجاح
            Stack(
              alignment: Alignment.center,
              children: [
                // الخلفية (الدائرة أو الصورة الأساسية)
                Image.asset(
                  "assets/images/icons/5965208742762581546.jpg",
                  width: 90,
                  height: 90,
                ),
                // الأيقونة العلوية
                Image.asset(
                  "assets/images/icons/5965208742762581545.jpg",
                  width: 50,
                  height: 50,
                ),
              ],
            ),

            const SizedBox(height: 30),

            // نص التأكيد الكبير
            Text(
              "!تم الحجز بنجاح",
              style: GoogleFonts.cairo(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 10),

            // نص التوضيح الفرعي
            Text(
              "تمت اضافة تذكرتك الي تذاكري",
              style: GoogleFonts.cairo(
                fontSize: 18,
                color: Colors.grey[600],
                fontWeight: FontWeight.w400,
              ),
            ),

            const SizedBox(height: 60),

            // مؤشر تحميل بسيط يعطي إيحاء بالانتقال
            const CircularProgressIndicator(
              color: Colors.black,
              strokeWidth: 2,
            ),
          ],
        ),
      ),
    );
  }
}