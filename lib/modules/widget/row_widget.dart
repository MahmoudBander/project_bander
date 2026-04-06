import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_color.dart';

class RowWidget extends StatelessWidget {
  final String title;
  final IconData icon;

  const RowWidget({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(12, 0, 0, 0),
          child: IconButton(
            onPressed: () {},
            icon: Icon(Icons.chevron_left, size: 40),
          ),
        ),
        Row(
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 30,
                fontFamily: "Cairo",
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                decoration: BoxDecoration(
                  border: BoxBorder.all(color: AppColor.grey),
                  borderRadius: BorderRadius.circular(25),
                  color: AppColor.grey,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Icon(icon, weight: 24),
                ),
              ),
            ),
          ],
        )

      ],
    );
  }
}
