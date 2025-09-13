import 'package:flutter/material.dart';
import 'package:spotify_clone/bottombar.dart';
import 'package:spotify_clone/homepage.dart';


class Createpopup extends StatefulWidget {
  const Createpopup({super.key});

  @override
  State<Createpopup> createState() => _CreatepopupState();
}

class _CreatepopupState extends State<Createpopup> {
  int selected=3;
  @override
  Widget build(BuildContext context) {
    // Don't build anything if not selected
    if (selected!=3) return SizedBox.shrink();

    return Positioned(
      bottom: 60, // Keep it above your bottom bar
      left: 0,
      right: 0,
      child: Container(
        height: 200,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, -5),
            ),
          ],
        ),
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              "This is your popup!",
              style: TextStyle(fontSize: 20),
            ),
            Spacer(),
            // ElevatedButton(
            //   onPressed: () {
            //     setState(() {
            //       selected = false; // hide the popup
            //     });
            //   },
            //   child: Text("Close"),
            // )
          ],
        ),
      ),
    );
  }
}
