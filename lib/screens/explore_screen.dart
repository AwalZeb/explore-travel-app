import 'package:explore_travel_app/screens/trip_detail.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String iceberg =
        "Below the snowline,caradhras is described as having dull red slopes ,as if stained with blood its perhaps the orogin of its name";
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
      drawer: Drawer(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                children: [
                  Text(
                    "Explore",
                    style: TextStyle(fontSize: 48, color: Colors.white),
                  ),
                  Icon(Icons.keyboard_arrow_down_rounded),
                ],
              ),
            ),
            SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                children: [
                  Icon(Icons.location_on),
                  SizedBox(width: 6),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: ' Search for a destination',
                      ),
                    ),
                  ),
                  SizedBox(width: 6),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFFFCC00),

                      borderRadius: BorderRadius.circular(12),
                    ),
                    height: 40,
                    width: 40,

                    child: Icon(Icons.search),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Image.asset("assets/images/cave.png"),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Troll Cave",
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge!.copyWith(color: Colors.white),
                  ),
                  Icon(Icons.bookmark),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 8,
              ),
              child: Text(
                "Even during the daytime, a troll cave is dark because the trolls keep the blinds full down so ...  ",
                style: GoogleFonts.aBeeZee(color: Colors.white, fontSize: 13),
              ),
            ),
            SizedBox(height: 16),
            InkWell(
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => TripDetail()));
              },
              child: Hero(
                tag: 'myImage',
                child: Image.asset("assets/images/Image copy.png"),
              ),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Caradhras Iceberg",
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge!.copyWith(color: Colors.white),
                  ),
                  Icon(Icons.bookmark),
                ],
              ),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                iceberg,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.aBeeZee(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
