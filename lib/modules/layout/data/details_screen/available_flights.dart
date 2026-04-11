import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../widget/trip_model.dart';
import '../../home.dart';
import 'details_screen.dart';

class AvailableFlights extends StatefulWidget {
  const AvailableFlights({super.key});

  @override
  State<AvailableFlights> createState() => _AvailableFlightsState();
}

class _AvailableFlightsState extends State<AvailableFlights> {
  final List<TripDetails> trips = [
    TripDetails(
      trainName: 'قطار النيل السريع',
      tripType: 'VIP',
      from: 'القاهرة',
      to: 'أسوان',
      date: '25 ديسمبر 2025',
      stations: [
        Station(
          name: 'محطة القاهرة (رمسيس)',
          time: 'وقت المغادرة 10:00 صباحاً',
          isDeparture: true,
        ),
        Station(
          name: 'محطة الأقصر',
          time: 'وقت الوصول 10:00 مساءً',
          isDeparture: false,
        ),
        Station(
          name: 'محطة أسوان',
          time: 'وقت الوصول 8:00 مساءً',
          isDeparture: false,
        ),
      ],
      ticketTypes: [
        TicketType(
          name: 'درجة أولى',
          description: 'مقاعد مريحة',
          price: '150 ج.م',
          discount: 'خصم 10% للحجز المبكر',
        ),
        TicketType(
          name: 'درجة ثانية',
          description: 'مقاعد مريحة',
          price: '100 ج.م',
          discount: '',
        ),
      ],
    ),
    TripDetails(
      trainName: 'رحالة الصحراء',
      tripType: 'نوم',
      from: 'الاسكندرية',
      to: 'الاقصر',
      date: '26 ديسمبر 2025',
      stations: [
        Station(
          name: 'محطة الاسكندرية',
          time: 'وقت المغادرة 10:00 صباحاً',
          isDeparture: true,
        ),
        Station(
          name: 'محطة القاهرة',
          time: 'وقت الوصول 4:00 مساءً',
          isDeparture: false,
        ),
        Station(
          name: 'محطة الاقصر',
          time: 'وقت الوصول 8:00 مساءً',
          isDeparture: false,
        ),
      ],
      ticketTypes: [
        TicketType(
          name: 'درجة أولى',
          description: 'عربة نوم',
          price: '250 ج.م',
          discount: 'خصم 5%',
        ),
        TicketType(
          name: 'درجة ثانية',
          description: 'مقاعد نوم',
          price: '200 ج.م',
          discount: '',
        ),
      ],
    ),
    TripDetails(
      trainName: 'سريع البحر الاحمر',
      tripType: 'سريع',
      from: 'القاهرة',
      to: 'الغردقة',
      date: '27 ديسمبر 2025',
      stations: [
        Station(
          name: 'محطة القاهرة',
          time: 'وقت المغادرة 10:00 صباحاً',
          isDeparture: true,
        ),
        Station(
          name: 'محطة السويس',
          time: 'وقت الوصول 1:00 مساءً',
          isDeparture: false,
        ),
        Station(
          name: 'محطة الغردقة',
          time: 'وقت الوصول 5:00 مساءً',
          isDeparture: false,
        ),
      ],
      ticketTypes: [
        TicketType(
          name: 'درجة أولى',
          description: 'مقاعد مريحة',
          price: '180 ج.م',
          discount: 'خصم 15%',
        ),
        TicketType(
          name: 'درجة ثانية',
          description: 'مقاعد عادية',
          price: '80 ج.م',
          discount: '',
        ),
      ],
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    Home.route,
                        (route) => false, // بيمسح الصفحات اللي فاتت عشان يظهر البوتوم بار كأنك لسه داخل
                    arguments: 4,     // رقم 3 هو الـ Index بتاع صفحة "تذاكري" في الـ list بتاعتك
                  );
                },
                icon: Icon(Icons.arrow_back, weight: 30),
              ),

              SizedBox(height: 10),

              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "الرحلات المتاحة",
                  style: GoogleFonts.cairo(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: 15),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.black, width: 1),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.keyboard_arrow_down, size: 18),
                          SizedBox(width: 5),
                          Text(
                            "السعر",
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(width: 5),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(58),
                        border: Border.all(color: Colors.black, width: 1),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.keyboard_arrow_down, size: 18),
                          SizedBox(width: 5),
                          Text(
                            "الوقت",
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(width: 5),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.black, width: 1),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.keyboard_arrow_down, size: 18),
                          SizedBox(width: 5),
                          Text(
                            "الفئة",
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(width: 5),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.black, width: 1),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.keyboard_arrow_down, size: 18),
                          SizedBox(width: 2),
                          Text(
                            "نوع القطار",
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              Container(
                width: 411,
                height: 180,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.white),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x00000040).withOpacity(0.4),
                      blurRadius: 4,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.amberAccent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "VIP",
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetailsScreen(tripDetails: trips[0]),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(75),
                              ),
                            ),
                            child: Text(
                              "تفاصيل",
                              style: GoogleFonts.cairo(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 2),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "قطار النيل السريع",
                            style: GoogleFonts.cairo(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Text(
                            "القاهرة (10:00 ص) ← أسوان (8:00 م)",
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Text(
                            "المدة 10 ساعات",
                            style: GoogleFonts.cairo(
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Text(
                            "300-150ج.م",
                            style: GoogleFonts.cairo(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                "25 مقعد متاح",
                                style: GoogleFonts.cairo(
                                  fontSize: 13,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(width: 4),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Container(
                width: 411,
                height: 180,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.white),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x00000040).withOpacity(0.4),
                      blurRadius: 4,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blueAccent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "نوم",
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.black87,
                            ),
                          ),
                        ),

                        SizedBox(
                          width: 100,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetailsScreen(tripDetails: trips[1]),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(75),
                              ),
                            ),
                            child: Text(
                              "تفاصيل",
                              style: GoogleFonts.cairo(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 2),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "رحالة الصحراء",
                            style: GoogleFonts.cairo(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Text(
                            "الاسكندرية (10:00 ص) ← الاقصر (8:00 م)",
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Text(
                            "المدة 10 ساعات",
                            style: GoogleFonts.cairo(
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Text(
                            "250-250ج.م",
                            style: GoogleFonts.cairo(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                ' 15 مقعد متاح',
                                style: GoogleFonts.cairo(
                                  fontSize: 13,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(width: 4),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Container(
                width: 411,
                height: 180,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.white),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x00000040).withOpacity(0.4),
                      blurRadius: 4,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "سريع",
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetailsScreen(tripDetails: trips[2]),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(75),
                              ),
                            ),
                            child: Text(
                              "تفاصيل",
                              style: GoogleFonts.cairo(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 2),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "سريع البحر الاحمر",
                            style: GoogleFonts.cairo(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Text(
                            "القاهرة (10:00 ص) ← الغردقة (8:00 م)",
                            style: GoogleFonts.cairo(
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Text(
                            "المدة 7 ساعات",
                            style: GoogleFonts.cairo(
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Text(
                            "180-80ج.م",
                            style: GoogleFonts.cairo(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                ' 30 مقعد متاح',
                                style: GoogleFonts.cairo(
                                  fontSize: 13,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(width: 4),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
