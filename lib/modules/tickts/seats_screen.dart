import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widget/img_seats/img_seats.dart';
import 'confirmation_screen.dart';


class Seatsscreen extends StatelessWidget {
  const Seatsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                color: Colors.black,
              ),
              Expanded(
                child: Container(width: double.infinity, color: Colors.white),
              ),
            ],
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  SizedBox(width: 75),
                  Text(
                    "اختر مقعدك ",
                    style: GoogleFonts.cairo(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  Spacer(),
                ],
              ),
            ),
          ),
          Positioned(
            top: 140,
            left: 16,
            right: 16,
            bottom: 40,
            child: Column(
              children: [
                Expanded(
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(color: Colors.black12, blurRadius: 10),
                        ],
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            SizedBox(height: 25),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                buildClassItem("درجة اولي", true),
                                buildClassItem("درجة ثانية", false),
                                buildClassItem("عربة نوم", false),
                              ],
                            ),

                            SizedBox(height: 15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                buildLegend("متاح", Color(0xffBEB3B3)),
                                buildLegend("مختار", Color(0xff361AAE)),
                                buildLegend("محجوز", Color(0xffD70D0D)),
                              ],
                            ),
                            SizedBox(height: 20),
                            ImgSeats(
                              nameimg: "assets/images/seats_img/D1.png",
                              num: "1",
                            )
                            //حط الكراسي هنا
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 40),
                SizedBox(
                  width: 394,
                  height: 72,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ConfirmationScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(59),
                      ),
                    ),
                    child: Text(
                      "تأكيد الاختيار",
                      style: GoogleFonts.cairo(
                        fontWeight: FontWeight.w700,
                        fontSize: 32,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildClassItem(String text, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? Colors.black : Colors.grey.shade300,

        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(
        text,
        style: GoogleFonts.cairo(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: isSelected ? Colors.white : Colors.black,
        ),
      ),
    );
  }

  Widget buildLegend(String text, Color color) {
    return Row(
      children: [
        CircleAvatar(radius: 15, backgroundColor: color),
        SizedBox(width: 12),
        Text(
          text,
          style: GoogleFonts.cairo(fontSize: 20, fontWeight: FontWeight.w400),
        ),
      ],
    );
  }
}
