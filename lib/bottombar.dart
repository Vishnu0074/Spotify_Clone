import 'package:flutter/material.dart';

class CreateBottomSheet extends StatelessWidget {
  const CreateBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.4,
      minChildSize: 0.2,
      maxChildSize: 0.85,
      builder: (context, controller) {
        return Container(
          height: MediaQuery.of(context).size.height*0.3,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
            ),
            child: ListView(
              controller: controller,
              children: [
                SizedBox(height: 10),
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                ListTile(
                  leading: Container(
                    height: 50,
                    width: 50,
                    child: Icon(Icons.playlist_add, color: Colors.white),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(50)
                  ),
                  ),
                  title: Text("Playlist",style: TextStyle(
                    fontSize: 15,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),),
                  subtitle: Text("Build a playlist with songs, or episodes",style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                  ),),
                ),
                ListTile(
                  leading: Container(
                    height: 50,
                    width: 50,
                    child: Icon(Icons.groups_outlined, color: Colors.white),
                    decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(50)
                    ),
                  ),
                  title: Text("Collaborative Playlist",style: TextStyle(
                    fontSize: 15,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),),
                  subtitle: Text("Invite friends and create something together",style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                  ),),
                ),
                ListTile(
                  leading: Container(
                    height: 50,
                    width: 50,
                    child: Icon(Icons.change_circle_outlined, color: Colors.white),
                    decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(50)
                    ),
                  ),
                  title: Text("Blend",style: TextStyle(
                    fontSize: 15,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),),
                  subtitle: Text("Combines tastes in a shared playlist with friends",style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                  ),),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
