import 'package:flutter/material.dart';
import 'package:spotify_clone/bottom/libraryArtists.dart';
import 'package:spotify_clone/bottombar.dart';
import 'package:spotify_clone/login.dart';
import 'package:video_player/video_player.dart';
import 'package:spotify_clone/bottom/premium.dart';
import 'package:spotify_clone/bottom/search.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  late VideoPlayerController _controller;
  late VideoPlayerController _controller2;
  late VideoPlayerController _controller3;
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset("assets/videos/vid2.mp4")
      ..initialize().then((_) {
        setState(() {});
        _controller.setVolume(0.0);
        _controller.setLooping(true);
        _controller.play();
      });

    _controller2 = VideoPlayerController.asset("assets/videos/vid3.mp4")
      ..initialize().then((_) {
        setState(() {});
        _controller2.setVolume(0.0);
        _controller2.setLooping(true);
        _controller2.play();
      });

    _controller3 = VideoPlayerController.asset("assets/videos/vid1.mp4")
      ..initialize().then((_) {
        setState(() {});
        _controller3.setVolume(0.0);
        _controller3.setLooping(true);
        _controller3.play();
      });


  }

  @override
  void dispose() {
    _controller.dispose();
    _controller2.dispose();
    _controller3.dispose();
    super.dispose();
  }

  List<Widget> pages = [
    Homepage(),
    Searchpage(),
    Libraryartists(),
    Premium(),
    CreateBottomSheet(),
  ];

  List<PopularRadio> radio = [
    PopularRadio(
      "Shreya Ghoshal,A.R. Rahman, Sachin-jigar...",
      "assets/radio/radio (8).jpg",
    ),
    PopularRadio(
      "A.R. Rahman,K.S. Chithra,Shankar Mahad...",
      "assets/radio/radio (2).jpg",
    ),
    PopularRadio(
      "Arijit Singh,A.R. Rahman, Sachin-Jigar,Badshah...",
      "assets/radio/radio (1).jpg",
    ),
    PopularRadio(
      "Sidhu Moose Wala, Divine,Prem Dhillon,Bo...",
      "assets/radio/radio (4).jpg",
    ),
    PopularRadio(
      "Yo Yo Honey Singh, Badshah, Shaarib Toshi",
      "assets/radio/radio (3).jpg",
    ),
    PopularRadio(
      "Lata Mangeshkar, Kishore Kumar, Mukesh, Kalyani...",
      "assets/radio/radio (5).jpg",
    ),
    PopularRadio(
      "Alka Yagnik, S. P. Balasubrahmanyam, Ku...",
      "assets/radio/radio (6).jpg",
    ),
    PopularRadio(
      "Pritam, KK, Shankar Mahadevan,Shankar-Eh..",
      "assets/radio/radio (7).jpg",
    ),
  ];
  List<EditorsPick> editor = [
    EditorsPick(
      "Mukesh, Kishore Kumar, Kalyani, Lata Mangeshkar...",
      "assets/album/albums (5).jpg",
    ),
    EditorsPick(
      "KK, Pritam, Shankar-Ehsaan-Loy, Shankar Mahadevan...",
      "assets/album/albums (4).jpg",
    ),
    EditorsPick(
      "Badshah, A.R. Rahman, Arijit Singh, Sachin-Jigar...",
      "assets/album/albums (1).jpg",
    ),
    EditorsPick(
      "Sachin-Jigar, Shreya Ghoshal, A.R. Rahman...",
      "assets/album/albums (3).jpg",
    ),
    EditorsPick(
      "Shankar Mahadevan, K.S. Chithra, A.R. Rahman...",
      "assets/album/albums (2).jpg",
    ),
    EditorsPick(
      "Badshah, Shaarib Toshi, Yo Yo Honey Singh",
      "assets/album/albums (6).jpg",
    ),
  ];
  List<EditorsPick> editor1 = [
    EditorsPick(
      "Badshah, Shaarib Toshi, Yo Yo Honey Singh",
      "assets/album/albums (6).jpg",
    ),
    EditorsPick(
      "KK, Pritam, Shankar-Ehsaan-Loy, Shankar Mahadevan...",
      "assets/album/albums (4).jpg",
    ),
    EditorsPick(
      "Shankar Mahadevan, K.S. Chithra, A.R. Rahman...",
      "assets/album/albums (2).jpg",
    ),
    EditorsPick(
      "Mukesh, Kishore Kumar, Kalyani, Lata Mangeshkar...",
      "assets/album/albums (5).jpg",
    ),
    EditorsPick(
      "Sachin-Jigar, Shreya Ghoshal, A.R. Rahman...",
      "assets/album/albums (3).jpg",
    ),
    EditorsPick(
      "Badshah, A.R. Rahman, Arijit Singh, Sachin-Jigar...",
      "assets/album/albums (1).jpg",
    ),
  ];

  List<Albums> album = [
    Albums(
      "Lata Mangeshkar, Kishore Kumar, Mukesh, Kalyani...",
      "assets/editors/editors (5).jpg",
    ),
    Albums(
      "Pritam, KK, Shankar Mahadevan,Shankar-Eh..",
      "assets/editors/editors (3).jpg",
    ),
    Albums(
      "Arijit Singh,A.R. Rahman, Sachin-Jigar,Badshah...",
      "assets/editors/editors (1).jpg",
    ),
    Albums(
      "Shreya Ghoshal,A.R. Rahman, Sachin-jigar...",
      "assets/editors/editors (4).jpg",
    ),
    Albums(
      "A.R. Rahman,K.S. Chithra,Shankar Mahad...",
      "assets/editors/editors (2).jpg",
    ),
    Albums(
      "Yo Yo Honey Singh, Badshah, Shaarib Toshi",
      "assets/editors/editors (6).jpg",
    ),
  ];
  List<Artists> artist = [
    Artists("Arijit Singh", "assets/artist/artist (5).jpg"),
    Artists("Yo Yo Honey Singh", "assets/artist/artist (2).jpg"),
    Artists("Udit Narayan", "assets/artist/artist (7).jpg"),
    Artists("A.R. Rahman", "assets/artist/artist (4).jpg"),
    Artists("Anirudh", "assets/artist/artist (3).jpg"),
    Artists("Sachin-Jigar", "assets/artist/artist (1).jpg"),
  ];
  int selected = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  void closeDrawer() {
    Navigator.of(context).pop(); // closes the drawer
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer:  Drawer(
        child: Container(
          color: Colors.black,
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              UserAccountsDrawerHeader(
                decoration: BoxDecoration(color: Colors.black),
                accountName: Text("Vishnu S", style: TextStyle(color: Colors.white)),
                accountEmail: Text("vishnusajan71@gmail.com", style: TextStyle(color: Colors.grey[400])),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: NetworkImage('https://yt3.googleusercontent.com/ytc/AIdro_lvjgMWL5cPETxVNAE7dJbDRuhA0jPcT3L8rcwtP22aYH4=s120-c-k-c0x00ffffff-no-rj'),
                ),
              ),
              _buildDrawerItem(Icons.person, 'Profile'),
              _buildDrawerItem(Icons.library_music, 'Your Library'),
              _buildDrawerItem(Icons.favorite_border, 'Liked Songs'),
              _buildDrawerItem(Icons.history, 'Recently Played'),
              _buildDrawerItem(Icons.settings, 'Settings'),
              _buildDrawerItem(Icons.workspace_premium, 'Go Premium'),
              Divider(color: Colors.grey[700]),
              _buildDrawerItem(Icons.logout, 'Log Out'),
            ],
          ),
        ),
      ),
      backgroundColor: Color(0xff191414),
      body: (selected == 0)
          ? SafeArea(
            child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        InkWell(
                          onTap: openDrawer,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: CircleAvatar(
                              backgroundImage: AssetImage(
                                "assets/spotify_logo.png",
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: Container(
                            child: Center(
                              child: Text("All", style: TextStyle(fontSize: 16)),
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xff1DB954),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            height: 35,
                            width: 60,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: Container(
                            child: Center(
                              child: Text(
                                "Music",
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xff1DB954),
                              borderRadius: BorderRadius.circular(34),
                            ),
                            height: 35,
                            width: 67,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: Container(
                            child: Center(
                              child: Text(
                                "Podcasts",
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xff1DB954),
                              borderRadius: BorderRadius.circular(48),
                            ),
                            height: 35,
                            width: 84,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 10,
                      ),
                      child: Text(
                        "Popular Radio",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 27,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal, // Horizontal scroll
                        itemCount: radio.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 150,
                                  width: 150,
                                  child: Image.asset(
                                    "${radio[index].img}",
                                    fit: BoxFit.cover,
                                  ),
                                  clipBehavior: Clip.hardEdge,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                SizedBox(height: 6),
                                Container(
                                  width: 150,
                                  height: 30,
                                  child: Text(
                                    "${radio[index].name}",
                                    maxLines: 2,
                                    softWrap: true,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 15,
                                      height: 1,
                                      color: Colors.white54,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 10,
                      ),
                      child: Text(
                        "Editor's Pick",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 27,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 200, // Enough to hold image + text
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal, // Horizontal scroll
                        itemCount: editor.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 150,
                                  width: 150,
                                  child: Image.asset(
                                    "${editor[index].img}",
                                    fit: BoxFit.cover,
                                  ),
                                  clipBehavior: Clip.hardEdge,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                SizedBox(height: 6),
                                Container(
                                  width: 150,
                                  height: 30,
                                  child: Text(
                                    "${editor[index].name}",
                                    maxLines: 2,
                                    softWrap: true,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14,
                                      height: 1,
                                      color: Colors.white54,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 10,
                      ),
                      child: Text(
                        "Albums and Singles",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 27,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 200, // Enough to hold image + text
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal, // Horizontal scroll
                        itemCount: album.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 150,
                                  width: 150,
                                  child: Image.asset(
                                    "${album[index].img}",
                                    fit: BoxFit.cover,
                                  ),
                                  clipBehavior: Clip.hardEdge,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                SizedBox(height: 6),
                                Container(
                                  width: 150,
                                  height: 30,
                                  child: Text(
                                    "${album[index].name}",
                                    maxLines: 2,
                                    softWrap: true,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14,
                                      height: 1,
                                      color: Colors.white54,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 10,
                      ),
                      child: Text(
                        "Popular Artists",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 27,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 230, // Enough to hold image + text
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal, // Horizontal scroll
                        itemCount: album.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 160,
                                  width: 160,
                                  child: Image.asset(
                                    "${artist[index].img}",
                                    fit: BoxFit.cover,
                                  ),
                                  clipBehavior: Clip.hardEdge,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(160 / 2),
                                  ),
                                ),
                                SizedBox(height: 6),
                                Container(
                                  width: 150,
                                  height: 50,
                                  child: Center(
                                    child: Text(
                                      "${artist[index].name}",
                                      style: TextStyle(
                                        fontSize: 17,
                                        height: 1,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 15.0,
                              bottom: 10,
                            ),
                            child: Text(
                              "Find your next Favourite Song",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10.0, left: 5),
                            child: Container(
                              width: MediaQuery.of(context).size.width,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    Stack(
                                      children: [
                                        Container(
                                          height: 227,
                                          width:
                                              MediaQuery.of(context).size.width *
                                              0.27,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          clipBehavior: Clip
                                              .hardEdge, // Ensure content respects rounded corners
                                          child: _controller.value.isInitialized
                                              ? FittedBox(
                                                  fit: BoxFit.cover,
                                                  child: SizedBox(
                                                    width: _controller
                                                        .value
                                                        .size
                                                        .width,
                                                    height: _controller
                                                        .value
                                                        .size
                                                        .height,
                                                    child: VideoPlayer(_controller),
                                                  ),
                                                )
                                              : Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                ),
                                        ),

                                        Positioned(
                                          bottom: 10,
                                          left: 14,
                                          child: Container(
                                            width: 100,
                                            child: Text(
                                              "Similar songs from recent",
                                              style: TextStyle(
                                                fontSize: 17,
                                                height: 1.3,
                                                fontWeight: FontWeight.w700,
                                                color: Colors.white,
                                              ),
                                              maxLines: 3,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Stack(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(left: 22.0),
                                          child: Container(
                                            height: 227,
                                            width:
                                                MediaQuery.of(context).size.width *
                                                0.27,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(20),
                                            ),
                                            clipBehavior: Clip
                                                .hardEdge, // Ensure content respects rounded corners
                                            child: _controller2.value.isInitialized
                                                ? FittedBox(
                                                    fit: BoxFit.cover,
                                                    child: SizedBox(
                                                      width: _controller2
                                                          .value
                                                          .size
                                                          .width,
                                                      height: _controller2
                                                          .value
                                                          .size
                                                          .height,
                                                      child: VideoPlayer(
                                                        _controller2,
                                                      ),
                                                    ),
                                                  )
                                                : Center(
                                                    child:
                                                        CircularProgressIndicator(),
                                                  ),
                                          ),
                                        ),

                                        Positioned(
                                          bottom: 10,
                                          left: 24,
                                          child: Container(
                                            width: 100,
                                            child: Text(
                                              "Similar songs from recent",
                                              style: TextStyle(
                                                fontSize: 17,
                                                height: 1.3,
                                                fontWeight: FontWeight.w700,
                                                color: Colors.white,
                                              ),
                                              maxLines: 3,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Stack(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(left: 20.0),
                                          child: Container(
                                            height: 227,
                                            width:
                                                MediaQuery.of(context).size.width *
                                                0.27,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(20),
                                            ),
                                            clipBehavior: Clip
                                                .hardEdge, // Ensure content respects rounded corners
                                            child: _controller3.value.isInitialized
                                                ? FittedBox(
                                                    fit: BoxFit.cover,
                                                    child: SizedBox(
                                                      width: _controller3
                                                          .value
                                                          .size
                                                          .width,
                                                      height: _controller3
                                                          .value
                                                          .size
                                                          .height,
                                                      child: VideoPlayer(
                                                        _controller3,
                                                      ),
                                                    ),
                                                  )
                                                : Center(
                                                    child:
                                                        CircularProgressIndicator(),
                                                  ),
                                          ),
                                        ),
                                        Positioned(
                                          bottom: 10,
                                          left: 24,
                                          child: Container(
                                            width: 100,
                                            child: Text(
                                              "Similar songs from recent",
                                              style: TextStyle(
                                                fontSize: 17,
                                                height: 1.3,
                                                fontWeight: FontWeight.w700,
                                                color: Colors.white,
                                              ),
                                              maxLines: 3,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 10,
                      ),
                      child: Text(
                        "India's Best",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 27,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 200, // Enough to hold image + text
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal, // Horizontal scroll
                        itemCount: editor1.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 150,
                                  width: 150,
                                  child: Image.asset(
                                    "${editor1[index].img}",
                                    fit: BoxFit.cover,
                                  ),
                                  clipBehavior: Clip.hardEdge,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                SizedBox(height: 6),
                                Container(
                                  width: 150,
                                  height: 30,
                                  child: Text(
                                    "${editor1[index].name}",
                                    maxLines: 2,
                                    softWrap: true,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14,
                                      height: 1,
                                      color: Colors.white54,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                  ],
                ),
              ),
          )
          : selected == 1
          ? Searchpage()
          : selected == 2
          ? Libraryartists()
          : selected == 3
          ? Premium()
          : Premium(),
      //:pages[selected],
      extendBody: true,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selected,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0x64202020),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        elevation: 20,
          onTap: (index) {
            if (index == 4) {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => CreateBottomSheet(),
              );
            } else {
              setState(() {
                selected = index;
              });
            }
          },

          items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.music_note_outlined),
            label: 'Your Library',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/spotify_logo.png", height: 20, width: 20),
            label: 'Premium',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Create'),
        ],
      ),

    );
  }

  ListTile _buildDrawerItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: TextStyle(color: Colors.white)),
      onTap: () {

      },
    );
  }
}

class PopularRadio {
  String? name, img;
  PopularRadio(this.name, this.img);
}

class EditorsPick {
  String? name, img;
  EditorsPick(this.name, this.img);
}

class Albums {
  String? name, img;
  Albums(this.name, this.img);
}

class Artists {
  String? name, img;
  Artists(this.name, this.img);
}
