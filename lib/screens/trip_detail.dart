import 'package:explore_travel_app/screens/summary_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TripDetail extends StatelessWidget {
  const TripDetail({super.key});

  @override
  Widget build(BuildContext context) {
    String iceberg =
        "Below the snowline,caradhras is described as having dull red slopes ,as if stained with blood its perhaps the orogin of its name...";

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

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Hero(
                tag: 'myImage',
                child: Image.asset("assets/images/Image2.png"),
              ),
            ),
            SizedBox(height: 26),
            Row(
              children: [
                Text(
                  "Caradhras Iceberg",
                  style: TextStyle(color: Colors.white, fontSize: 28),
                ),
                SizedBox(width: 80),
                Row(
                  children: [
                    Icon(Icons.bookmark),
                    SizedBox(width: 8),
                    Icon(Icons.more_vert),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16),

            Text(iceberg, style: GoogleFonts.aBeeZee(color: Colors.white)),
            SizedBox(height: 36),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFFCC00),

                      foregroundColor: Colors.black,
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => SummaryScreen(),
                        ),
                      );
                    },
                    child: Text("Book This Trip"),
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
