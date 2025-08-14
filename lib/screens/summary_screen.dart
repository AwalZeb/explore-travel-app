import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  var checkButton1 = false;
  var checkButton2 = false;

  var checkBox = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Zeb Developer",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16), // Rounded border
              child: Image.asset(
                'assets/images/awal.jpg', // Replace with your image
                width: 36,
                height: 36,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                textAlign: TextAlign.start,
                "Summery of \n your trip to \n Caradhras \nIceberg",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 8),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                height: 200,
                width: 150,
                child: Image.asset(
                  "assets/images/image3.png",
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Do you want to purchase in-flight meals?",
                  style: GoogleFonts.afacad(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Switch(
                  activeColor: Color(0xFFFFCC00),

                  value: checkButton1,
                  onChanged: (isChecked) {
                    setState(() {
                      checkButton1 = isChecked;
                    });
                  },
                ),

                SizedBox(height: 30),
                Text(
                  "Do you have allergies?",
                  style: GoogleFonts.afacad(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Switch(
                  activeColor: Color(0xFFFFCC00),

                  value: checkButton2,
                  onChanged: (isChecked) {
                    setState(() {
                      checkButton2 = isChecked;
                    });
                  },
                ),
                SizedBox(height: 30),
                Text(
                  "Terms and Conditions",
                  style: GoogleFonts.aBeeZee(color: Colors.white, fontSize: 20),
                ),
                Row(
                  children: [
                    Checkbox(
                      value: checkBox,
                      onChanged: (isChecked) {
                        setState(() {
                          checkBox = isChecked ?? false;
                        });
                      },
                    ),
                    Text(
                      "I agree to the terms and conditions",
                      style: GoogleFonts.aBeeZee(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 28),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.black,
                          backgroundColor: Color(0xFFFFCC00),
                        ),
                        onPressed: () {},
                        child: Text(
                          "Confirm Booking",
                          style: GoogleFonts.aBeeZee(),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
