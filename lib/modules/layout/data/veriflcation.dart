import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/theme/app_color.dart';
import '../home.dart';

class Veriflcation extends StatefulWidget {
  static const route = "Veriflcation";

  const Veriflcation({super.key});

  @override
  State<Veriflcation> createState() => _VeriflcationState();
}

class _VeriflcationState extends State<Veriflcation> {
  File? _selectedImage; // متغير لحفظ الصورة اللي هنختارها

  // ميثود فتح المعرض واختيار الصورة
  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    // فتح معرض الصور
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _selectedImage = File(image.path); // حفظ مسار الصورة
      });
      print("تم اختيار صورة: ${image.path}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 120),
              child: Center(
                child: Container(
                  width: 350,
                  height: 500,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 1,
                        offset: const Offset(1, 5),
                      ),
                    ],
                    border: Border.all(color: Colors.grey.shade50),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "خدمة  الحصول علي  خصم",
                              style: TextStyle(
                                color: Color(0xff515050),
                                fontWeight: FontWeight.w700,
                                fontSize: 28,
                                fontFamily: "Cairo",
                              ),
                            ),
                          ),
                          Icon(Icons.check_box, size: 30),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "تذكرة مجانية بعد التحقق",
                          style: TextStyle(
                            color: Color(0xff9c9898),
                            fontFamily: "Cairo",
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 20, right: 30),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "اثبات الاستحقاق",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 24,
                                fontFamily: "Cairo",
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: _pickImage, // عند الضغط يفتح المعرض
                        child: Container(
                          width: double.infinity,
                          height: 65,
                          margin: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFFF5F5F5,
                            ), // لون رمادي فاتح جداً زي الصورة
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment
                                .end, // لترتيب العناصر من اليمين
                            children: [
                              const Text(
                                "ادخال مستند رسمي",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontFamily: "Cairo",
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(width: 15),
                              Icon(
                                Icons
                                    .edit_note_outlined, // أيقونة قريبة من اللي في الصورة
                                color: Colors.grey.shade600,
                                size: 30,
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_selectedImage != null)
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Image.file(_selectedImage!, height: 100),
                        ),
                      Text(
                        "او",
                        style: TextStyle(
                          fontFamily: "Cairo",
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: TextFormField(
                          textAlign: TextAlign.right, // لتبدأ الكتابة من اليمين
                          decoration: InputDecoration(
                            hintText: "ادخال الرقم القومي",
                            hintStyle: const TextStyle(
                              color: Colors.grey,
                              fontFamily:
                              "Cairo", // تأكد من إضافة الخط في مشروعك
                            ),
                            filled: true,
                            fillColor: const Color(
                              0xFFF5F5F5,
                            ), // لون الخلفية الرمادي الفاتح
                            suffixIcon: const Icon(
                              Icons.badge_outlined, // أيقونة مشابهة للصورة
                              color: Colors.grey,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 20,
                            ),
                            // إزالة الحدود الافتراضية وإضافة حواف دائرية خفيفة
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: Colors.grey.shade200,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        ".سيتم مراجعة الطلب قبل تأكيد الحجز",
                        style: TextStyle(
                          fontFamily: "Cairo",
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff7c7a7a),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      Home.route,
                          (route) => false, // بيمسح الصفحات اللي فاتت عشان يظهر البوتوم بار كأنك لسه داخل
                      arguments: 3,     // رقم 3 هو الـ Index بتاع صفحة "تذاكري" في الـ list بتاعتك
                    );

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF121212),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 5,
                  ),
                  child: const Text(
                    "البحث عن رحلات",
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
}
