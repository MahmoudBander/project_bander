import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_bander/modules/tickts/booked_screen.dart';


class ConfirmPayment extends StatefulWidget {
  final String? paymentMethod;

  const ConfirmPayment({Key? key, this.paymentMethod}) : super(key: key);

  @override
  _ConfirmPaymentState createState() => _ConfirmPaymentState();
}

class _ConfirmPaymentState extends State<ConfirmPayment> {
  final TextEditingController _cardNumberController = TextEditingController(
    text: "13458757654309765",
  );
  final TextEditingController _cardHolderController = TextEditingController(
    text: "ادخل الاسم كما هو علي البطاقة",
  );
  final TextEditingController _expiryDateController = TextEditingController(
    text: "MM / YY",
  );
  final TextEditingController _cvcController = TextEditingController(
    text: "123",
  );

  @override
  void dispose() {
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _expiryDateController.dispose();
    _cvcController.dispose();
    super.dispose();
  }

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
                  SizedBox(width: 85),
                  Text(
                    "بيانات الدفع",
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
            top: 150,
            left: 10,
            right: 10,
            bottom: 40,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Directionality(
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
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          if (widget.paymentMethod != null)
                            Container(
                              padding: EdgeInsets.all(12),
                              margin: EdgeInsets.only(bottom: 20),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.blue[200]!),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.info_outline,
                                    color: Colors.blue[800],
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    "طريقة الدفع المختارة: ${widget.paymentMethod}",
                                    style: GoogleFonts.cairo(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.blue[800],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          Row(
                            children: [
                              Icon(
                                Icons.payment_rounded,
                                color: Colors.black,
                                size: 35,
                              ),
                              SizedBox(width: 12),
                              Text(
                                "بيانات بطاقة الائتمان",
                                style: GoogleFonts.cairo(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),

                          Row(
                            children: [
                              Text(
                                "رقم البطاقة",
                                style: GoogleFonts.cairo(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.grey.shade300),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 8,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 12,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: 60,
                                    height: 28,
                                    child: Image.asset(
                                      "assets/images/icons/5965208742762581520.jpg",
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _cardNumberController,
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.cairo(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.grey,
                                      ),
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        isDense: true,
                                        contentPadding: EdgeInsets.zero,
                                        prefixIcon: Icon(
                                          Icons.credit_card_rounded,
                                          color: Colors.grey,
                                          size: 20,
                                        ),
                                        prefixIconConstraints: BoxConstraints(
                                          minWidth: 40,
                                        ),
                                      ),
                                      keyboardType: TextInputType.number,
                                      onTap: () {
                                        if (_cardNumberController.text ==
                                            "13458757654309765") {
                                          _cardNumberController.clear();
                                        }
                                      },
                                      onEditingComplete: () {
                                        if (_cardNumberController
                                            .text
                                            .isEmpty) {
                                          _cardNumberController.text =
                                          "13458757654309765";
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 15),

                          // اسم صاحب البطاقة
                          Row(
                            children: [
                              Text(
                                "اسم صاحب البطاقة",
                                style: GoogleFonts.cairo(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.grey.shade300),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 8,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: TextFormField(
                              controller: _cardHolderController,
                              style: GoogleFonts.cairo(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 12,
                                ),
                                prefixIcon: Icon(
                                  Icons.person,
                                  color: Colors.grey,
                                  size: 20,
                                ),
                              ),
                              keyboardType: TextInputType.text,
                              onTap: () {
                                if (_cardHolderController.text ==
                                    "ادخل الاسم كما هو علي البطاقة") {
                                  _cardHolderController.clear();
                                }
                              },
                              onEditingComplete: () {
                                if (_cardHolderController.text.isEmpty) {
                                  _cardHolderController.text =
                                  "ادخل الاسم كما هو علي البطاقة";
                                }
                              },
                            ),
                          ),
                          SizedBox(height: 40),

                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "تاريخ الانتهاء",
                                      style: GoogleFonts.cairo(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(14),
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.08,
                                            ),
                                            blurRadius: 8,
                                            offset: Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: TextFormField(
                                        controller: _expiryDateController,
                                        style: GoogleFonts.cairo(
                                          fontSize: 14,
                                          color: Colors.grey[400],
                                        ),
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                          isDense: true,
                                          contentPadding: EdgeInsets.symmetric(
                                            horizontal: 15,
                                            vertical: 12,
                                          ),

                                          prefixIcon: Icon(
                                            Icons.calendar_month_sharp,
                                            color: Colors.grey,
                                            size: 20,
                                          ),
                                          prefixIconConstraints: BoxConstraints(
                                            minWidth: 40,
                                          ),
                                        ),
                                        keyboardType: TextInputType.datetime,
                                        onTap: () {
                                          if (_expiryDateController.text ==
                                              "MM / YY") {
                                            _expiryDateController.clear();
                                          }
                                        },
                                        onEditingComplete: () {
                                          if (_expiryDateController
                                              .text
                                              .isEmpty) {
                                            _expiryDateController.text =
                                            "MM / YY";
                                          }
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 30),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "رمز CVC",
                                      style: GoogleFonts.cairo(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(14),
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.08,
                                            ),
                                            blurRadius: 8,
                                            offset: Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: TextFormField(
                                        controller: _cvcController,
                                        style: GoogleFonts.cairo(
                                          fontSize: 14,
                                          color: Colors.grey,
                                        ),
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                          isDense: true,
                                          contentPadding: EdgeInsets.symmetric(
                                            horizontal: 15,
                                            vertical: 12,
                                          ),

                                          prefixIcon: Icon(
                                            Icons.lock,
                                            color: Colors.grey,
                                            size: 20,
                                          ),
                                          prefixIconConstraints: BoxConstraints(
                                            minWidth: 40,
                                          ),
                                        ),
                                        keyboardType: TextInputType.number,
                                        obscureText: false,
                                        maxLength: 3,
                                        buildCounter:
                                            (
                                            context, {
                                          required currentLength,
                                          required isFocused,
                                          maxLength,
                                        }) => null,
                                        onTap: () {
                                          if (_cvcController.text == "123") {
                                            _cvcController.clear();
                                          }
                                        },
                                        onEditingComplete: () {
                                          if (_cvcController.text.isEmpty) {
                                            _cvcController.text = "123";
                                          }
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "300 جنية",
                              style: GoogleFonts.cairo(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              "سعر التذكرة",
                              style: GoogleFonts.cairo(
                                fontSize: 24,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "20 جنية",
                              style: GoogleFonts.cairo(
                                fontSize: 24,
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              "رسوم الخدمة",
                              style: GoogleFonts.cairo(
                                fontSize: 24,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "320 جنية",
                              style: GoogleFonts.cairo(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              "السعر الاجمالي ",
                              style: GoogleFonts.cairo(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: 349,
                    height: 76,
                    child: ElevatedButton(
                      onPressed: () {

                        Navigator.push(context, MaterialPageRoute(builder: (context)=>BookedScreen()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        elevation: 10,
                        shadowColor: Colors.black.withOpacity(0.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(59),
                        ),
                      ),
                      child: Text(
                        "تأكيد الدفع",
                        style: GoogleFonts.cairo(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.lock, color: Colors.grey[600], size: 18),
                      SizedBox(width: 3),
                      Text(
                        "جميع بياناتك أمنة ومشفرة بالكامل",
                        style: GoogleFonts.cairo(
                          fontSize: 15,
                          color: Color(0xff4D4D4D),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
