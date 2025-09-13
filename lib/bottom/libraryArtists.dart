import 'package:flutter/material.dart';

class Libraryartists extends StatefulWidget {
  const Libraryartists({super.key});

  @override
  State<Libraryartists> createState() => _LibraryartistsState();
}

List<Artists> art = [
  Artists("K.S. Chithra", "assets/popular/artist05.webp"),
  Artists("Vineeth Sreenivasan", "assets/popular/artist06.webp"),
  Artists("Shreya Ghoshal", "assets/popular/artist17.jpg"),
  Artists("Fejo", "assets/popular/artist04.webp"),
  Artists("Vithu Prathap", "assets/popular/artist07.webp"),
  Artists("A.R. Rahman", "assets/popular/artist09.jpg"),
  Artists("Anirudh Ravichander", "assets/popular/artist14.jpg"),
  Artists("Thirumali", "assets/popular/artist03.webp"),
  Artists("Alka Yagnik", "assets/popular/artist20.jpg"),
  Artists("Sachin-Jigar", "assets/popular/artist11.jpg"),
  Artists("Arijit Singh", "assets/popular/artist10.jpg"),
  Artists("Pritam", "assets/popular/artist08.jpg"),
];

class _LibraryartistsState extends State<Libraryartists> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff191414),
      body: SafeArea(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 30,
                        width: 30,
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(1.0),
                            child: Text("3",style: TextStyle(fontWeight: FontWeight.w500,fontSize:20,color: Colors.white),),
                          ),
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                              color: Color(0xff1DB954),
                        ),),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text("Your Library",style: TextStyle(fontSize: 25,fontWeight: FontWeight.w700,color: Colors.white),),
                          ],
                        ),
                        SizedBox(width: 100,),
                        Row(
                          children: [
                            Icon(Icons.search,size: 30,color: Colors.white,),
                            Icon(Icons.add,size: 30,color: Colors.white,),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: art.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 80,
                                width: 80,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(40),
                                  child: Image.asset(
                                    "${art[index].img}",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 5.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 23),
                              Text(
                                "${art[index].name}",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                              Text("Artist", style: TextStyle(fontSize: 15,color: Colors.white30)),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 70,
                            width: 70,
                            decoration: BoxDecoration(
                              color: Colors.white70,
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Icon(Icons.add, size: 25,color: Colors.white30,),
                          ),
                        ),
                        Center(
                          child: Text(
                            "Add artists",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.white60,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 70,
                            width: 70,
                            decoration: BoxDecoration(
                              color: Colors.white70,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(Icons.add, size: 25,color: Colors.white30,),
                          ),
                        ),
                        Center(
                          child: Text(
                            "Add artists",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.white60,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Artists {
  String? name, img;

  Artists(this.name, this.img);
}
