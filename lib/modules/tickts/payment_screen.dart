import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentScreen extends StatefulWidget {
  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int selectedPaymentMethod = 0;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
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
                  SizedBox(width: 120),
                  Text(
                    "الدفع",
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
            left: 32,
            right: 32,
            bottom: 40,

            child: SizedBox(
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
                          Text(
                            "اختر طريقة الدفع",
                            style: GoogleFonts.cairo(
                              fontSize: 32,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 50),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedPaymentMethod = 0;
                              });
                            },
                            child: Row(
                              children: [
                                Icon(Icons.credit_card, color: Colors.black),
                                SizedBox(width: 12),
                                Text(
                                  "بطاقة ائتمان",
                                  style: GoogleFonts.cairo(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Spacer(),
                                Icon(
                                  selectedPaymentMethod == 0
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked,
                                  color: selectedPaymentMethod == 0
                                      ? Colors.black
                                      : Colors.black54,
                                  size: 35,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 50),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedPaymentMethod = 1;
                              });
                            },
                            child: Row(
                              children: [
                                Icon(Icons.paypal, color: Colors.black),
                                SizedBox(width: 12),
                                Text(
                                  "PayPal",
                                  style: GoogleFonts.cairo(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Spacer(),
                                Icon(
                                  selectedPaymentMethod == 1
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked,
                                  color: selectedPaymentMethod == 1
                                      ? Colors.black
                                      : Colors.black54,
                                  size: 35,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 50),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedPaymentMethod = 2;
                              });
                            },
                            child: Row(
                              children: [
                                Icon(
                                  Icons.account_balance_wallet,
                                  color: Colors.black,
                                ),
                                SizedBox(width: 12),
                                Text(
                                  "المحفظه الإلكترونية",
                                  style: GoogleFonts.cairo(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Spacer(),
                                Icon(
                                  selectedPaymentMethod == 2
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked,
                                  color: selectedPaymentMethod == 2
                                      ? Colors.black
                                      : Colors.black54,
                                  size: 35,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 50),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedPaymentMethod = 3;
                              });
                            },
                            child: Row(
                              children: [
                                Icon(
                                  Icons.attach_money_outlined,
                                  color: Colors.black,
                                ),
                                SizedBox(width: 12),
                                Text(
                                  "نقدا في المحطة",
                                  style: GoogleFonts.cairo(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Spacer(),
                                Icon(
                                  selectedPaymentMethod == 3
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked,
                                  color: selectedPaymentMethod == 3
                                      ? Colors.black
                                      : Colors.black54,
                                  size: 35,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 50),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "320 جنية",
                        style: GoogleFonts.cairo(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "السعر الاجمالي ",
                        style: GoogleFonts.cairo(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 65),
                  SizedBox(
                    width: double.infinity,
                    height: 72,
                    child: ElevatedButton(
                      onPressed: () {
                        String method = "";
                        switch (selectedPaymentMethod) {
                          case 0:
                            method = "بطاقة ائتمان";
                            break;
                          case 1:
                            method = "PayPal";
                            break;
                          case 2:
                            method = "المحفظه الإلكترونية";
                            break;
                          case 3:
                            method = "نقدا في المحطة";
                            break;
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("تم اختيار: $method"),
                            duration: Duration(seconds: 2),
                          ),
                        );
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
                        "متابعه",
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
          ),
        ],
      ),
    );
  }
}
