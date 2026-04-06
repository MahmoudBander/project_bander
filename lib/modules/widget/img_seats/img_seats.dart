import 'package:flutter/material.dart';

class ImgSeats extends StatefulWidget {
  final String nameimg;
  final String num;
  const ImgSeats({super.key, required this.nameimg, required this.num});

  @override
  State<ImgSeats> createState() => _ImgSeatsState();
}

class _ImgSeatsState extends State<ImgSeats> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: (){},
          // تم إضافة widget. قبل المتغير وتصحيح طريقة عرض الصورة
          child: Image.asset(widget.nameimg),
        ),
        InkWell(
          onTap: (){},
          child: Image.asset(widget.nameimg),
        ),
        // إذا كنت تريد استخدام المتغير num أيضاً، استخدم widget.num
        Text(widget.num),
        InkWell(
          onTap: (){},
          child: Image.asset(widget.nameimg),
        ),
        InkWell(
          onTap: (){},
          child: Image.asset(widget.nameimg),
        ),
      ],
    );;
  }
}
