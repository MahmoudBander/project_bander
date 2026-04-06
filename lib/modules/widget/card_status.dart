import 'package:flutter/material.dart';

class CardStatus extends StatefulWidget {
  final String status;
  final String detals;
  const CardStatus({super.key, required this.detals, required this.status});

  @override
  State<CardStatus> createState() => _CardStatusState();
}

class _CardStatusState extends State<CardStatus> {
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Container(
        padding: const EdgeInsets.all(15),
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
        child: Row(
          children: [
            // الـ Checkbox على اليسار
            Transform.scale(
              scale: 1.2, // لتكبير حجم المربع قليلاً
              child: Checkbox(
                value: isChecked,
                activeColor: Colors.black, // لون المربع لما يتفعل
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                onChanged: (bool? value) {
                  setState(() {
                    isChecked = value ?? false;
                  });
                },
              ),
            ),
            const Spacer(),
            // النصوص على اليمين
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  widget.status,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    fontFamily: "Cairo",
                    color: Colors.black,
                  ),
                ),
                Text(
                  widget.detals,
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
