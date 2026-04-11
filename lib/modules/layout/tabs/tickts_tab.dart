import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_bander/modules/widget/trip_model.dart';

import '../data/details_screen/details_screen.dart';
import '../home.dart';

class TicktsTab extends StatefulWidget {
  static const route = "TicktsTab";

  const TicktsTab({super.key});

  @override
  State<TicktsTab> createState() => _TicktsTabState();
}

class _TicktsTabState extends State<TicktsTab> {
  String selectedTab = 'القادمة';

  final List<Map<String, dynamic>> upcomingTickets = [
    {
      'status': 'قادمة',
      'route': 'القاهرة ← اسوان',
      'date': 'الاثنين , 28 اكتوبر , 8:30 صباحا',
      'price': '300.00 ج.م',
      'seatInfo': 'عربة 3 مقعد 2IB,2IA',
      'trainName': 'قطار النيل السريع',
      'statusColor': const Color(0xffBF810E),
      'statusBgColor': const Color(0xFFEFFF33).withOpacity(0.4),
    },
    {
      'status': 'قادمة',
      'route': 'الاقصر ← اسوان',
      'date': 'الثلاثاء , 29 اكتوبر , 8:30 مساءا',
      'price': '80.00 ج.م',
      'seatInfo': 'عربة 3 مقعد 2IB,2IA',
      'trainName': 'رحالة الصحراء',
      'statusColor': const Color(0xffBF810E),
      'statusBgColor': const Color(0xFFEFFF33).withOpacity(0.4),
    },
  ];

  final List<Map<String, dynamic>> completedTickets = [
    {
      'status': 'مكتملة',
      'route': 'أسوان ← الأقصر',
      'date': 'الاثنين , 28 اكتوبر , 8:30 صباحا',
      'price': '300.00 ج.م',
      'trainName': 'قطار النيل السريع',
      'statusColor': Colors.green,
      'statusBgColor': Colors.green.withOpacity(0.2),
    },
  ];

  final List<Map<String, dynamic>> cancelledTickets = [];

  List<Map<String, dynamic>> getCurrentTickets() {
    if (selectedTab == 'القادمة') {
      return upcomingTickets;
    } else if (selectedTab == 'المكتملة') {
      return completedTickets;
    } else {
      return cancelledTickets;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            height: 160,
            width: double.infinity,
            color: Colors.white,
            child: Stack(
              children: [
                Positioned(
                  left: 16,
                  bottom: 30,
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios, size: 20),
                    color: Colors.black,
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 40,
                  child: Center(
                    child: Text(
                      'تذاكري',
                      style: GoogleFonts.cairo(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(height: 1, width: double.infinity, color: Colors.grey[300]),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTabButton('الملغاة'),
                const SizedBox(width: 10),
                _buildTabButton('المكتملة'),
                const SizedBox(width: 10),
                _buildTabButton('القادمة'),
              ],
            ),
          ),
          Expanded(
            child: getCurrentTickets().isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.inbox_outlined,
                    size: 80,
                    color: Colors.grey.shade300,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    selectedTab == 'القادمة'
                        ? 'لا توجد تذاكر قادمة'
                        : selectedTab == 'المكتملة'
                        ? 'لا توجد تذاكر مكتملة'
                        : 'لا توجد تذاكر ملغاة',
                    style: GoogleFonts.cairo(
                      fontSize: 18,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: getCurrentTickets().length,
              itemBuilder: (context, index) {
                final ticket = getCurrentTickets()[index];

                if (selectedTab == 'المكتملة') {
                  return _buildSimpleTicketCard(
                    status: ticket['status'],
                    route: ticket['route'],
                    date: ticket['date'],
                    statusColor: ticket['statusColor'],
                    statusBgColor: ticket['statusBgColor'],
                    onCancel: () {},
                    onDetails: () {
                      _navigateToDetails(context, ticket);
                    },
                  );
                }

                return _buildTicketCardFull(
                  status: ticket['status'],
                  route: ticket['route'],
                  date: ticket['date'],
                  price: ticket['price'],
                  seatInfo: ticket['seatInfo'],
                  trainName: ticket['trainName'],
                  statusColor: ticket['statusColor'],
                  statusBgColor: ticket['statusBgColor'],
                  onCancel: () {},
                  onDetails: () {
                    _navigateToDetails(context, ticket);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // الدالة المعدلة لإرسال بيانات كاملة تحافظ على شكل صفحة التفاصيل
  void _navigateToDetails(BuildContext context, Map<String, dynamic> ticket) {
    String fromStation = ticket['route'].split(' ← ')[0];
    String toStation = ticket['route'].split(' ← ')[1];

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailsScreen(
          tripDetails: TripDetails(
            trainName: ticket['trainName'] ?? 'قطار النيل السريع',
            from: fromStation,
            to: toStation,
            date: ticket['date'],
            tripType: 'ذهاب فقط',
            // بيانات افتراضية للمحطات عشان المخطط الزمني يظهر
            stations: [
              Station(name: fromStation, time: '08:30 ص', isDeparture: true),
              Station(name: 'محطة وسيطة', time: '11:45 ص', isDeparture: false),
              Station(name: toStation, time: '03:15 م', isDeparture: false),
            ],
            // بيانات افتراضية للتذاكر عشان قسم الأسعار يظهر
            ticketTypes: [
              TicketType(
                  name: 'درجة أولى',
                  price: ticket['price'] ?? '300.00 ج.م',
                  description: 'تكييف، وجبات، مقاعد مريحة'),
              TicketType(
                  name: 'درجة ثانية',
                  price: '150.00 ج.م',
                  description: 'تكييف، مقاعد اقتصادية'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabButton(String title) {
    bool isSelected = selectedTab == title;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = title;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF1A1A1A) : Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: isSelected ? Colors.transparent : Colors.grey.shade400,
            ),
          ),
          child: Center(
            child: Text(
              title,
              style: GoogleFonts.cairo(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSimpleTicketCard({
    required String status,
    required String route,
    required String date,
    required Color statusColor,
    required Color statusBgColor,
    VoidCallback? onCancel,
    VoidCallback? onDetails,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: statusBgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: GoogleFonts.cairo(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
              ),
              Text(
                route,
                style: GoogleFonts.cairo(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              date,
              style: GoogleFonts.cairo(
                color: Colors.grey,
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: onCancel,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.red,
                    elevation: 2,
                    shadowColor: Colors.red,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(19),
                    ),
                  ),
                  child: Text(
                    "طلب استرداد",
                    style: GoogleFonts.cairo(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 80),
              Expanded(
                child: ElevatedButton(
                  onPressed: onDetails,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(75),
                    ),
                  ),
                  child: Text(
                    "تفاصيل",
                    style: GoogleFonts.cairo(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTicketCardFull({
    required String status,
    required String route,
    required String date,
    required String price,
    required String seatInfo,
    required String trainName,
    required Color statusColor,
    required Color statusBgColor,
    VoidCallback? onCancel,
    VoidCallback? onDetails,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: statusBgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: GoogleFonts.cairo(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
              ),
              Text(
                route,
                style: GoogleFonts.cairo(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              date,
              style: GoogleFonts.cairo(
                color: Colors.grey,
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    "سعر التذكرة",
                    style: GoogleFonts.cairo(
                      color: Colors.black,
                      fontSize: 19,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(width: 3),
                  const Icon(
                    Icons.price_change_rounded,
                    color: Color(0xFF0A7A82),
                    size: 25,
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    "المقعد",
                    style: GoogleFonts.cairo(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(width: 5),
                  const Icon(
                    Icons.event_seat_rounded,
                    color: Color(0xFF0A7A82),
                    size: 25,
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    "القطار",
                    style: GoogleFonts.cairo(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(width: 5),
                  const Icon(Icons.train, color: Color(0xFF0A7A82), size: 25),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                price,
                style: GoogleFonts.cairo(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                seatInfo,
                style: GoogleFonts.cairo(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                trainName,
                style: GoogleFonts.cairo(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (status != 'مكتملة' && status != 'ملغاة')
                Expanded(
                  child: ElevatedButton(
                    onPressed: onCancel,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.red,
                      elevation: 2,
                      shadowColor: Colors.red,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(19),
                      ),
                    ),
                    child: Text(
                      "الغاء",
                      style: GoogleFonts.cairo(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              if (status != 'مكتملة' && status != 'ملغاة')
                const SizedBox(width: 80),
              Expanded(
                child: ElevatedButton(
                  onPressed: onDetails,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(75),
                    ),
                  ),
                  child: Text(
                    "تفاصيل",
                    style: GoogleFonts.cairo(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}