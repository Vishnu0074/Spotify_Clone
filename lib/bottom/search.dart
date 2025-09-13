import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:video_player/video_player.dart';

class Searchpage extends StatefulWidget {
  const Searchpage({super.key});

  @override
  State<Searchpage> createState() => _SearchpageState();
}

class _SearchpageState extends State<Searchpage> {
  late VideoPlayerController _controller;
  late VideoPlayerController _controller2;
  late VideoPlayerController _controller3;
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

  List<Browsecat> cat = [
    Browsecat("Made For You", "assets/browse/browsecat06.jpg", "ff5733"),
    Browsecat("Upcoming Releases", "assets/browse/browsecat07.jpg", "ff6f61"),
    Browsecat("New Releases", "assets/browse/browsecat08.jpg", "f39c12"),
    Browsecat("Rain & Monsoon", "assets/browse/browsecat09.jpg", "e74c3c"),
    Browsecat("Hindi", "assets/browse/browsecat10.jpg", "9b59b6"),
    Browsecat("Kannada", "assets/browse/browsecat11.jpeg", "2980b9"),
    Browsecat("Marathi", "assets/browse/browsecat44.jpg", "1abc9c"),
    Browsecat("Charts", "assets/browse/browsecat13.jpg", "27ae60"),
    Browsecat("Podcast Charts", "assets/browse/browsecat14.jpg", "16a085"),
    Browsecat(
      "Podcast New Releases",
      "assets/browse/browsecat15.jpg",
      "e67e22",
    ),
    Browsecat("Video Podcasts", "assets/browse/browsecat16.jpg", "f1c40f"),
    Browsecat(
      "Business & Technology",
      "assets/browse/browsecat17.jpg",
      "d35400",
    ),
    Browsecat("Assamese", "assets/browse/browsecat18.jpg", "c0392b"),
    Browsecat("Bhojpuri", "assets/browse/browsecat56.jpg", "8e44ad"),
    Browsecat("Ghazals", "assets/browse/browsecat20.jpg", "34495e"),
    Browsecat("Discover", "assets/browse/browsecat21.jpg", "2ecc71"),
    Browsecat("Radio", "assets/browse/browsecat22.jpg", "f39c12"),
    Browsecat("Summer", "assets/browse/browsecat23.jpg", "00b894"),
    Browsecat("Pop", "assets/browse/browsecat24.jpg", "d63031"),
    Browsecat("Indie", "assets/browse/browsecat25.jpg", "fdcb6e"),
    Browsecat("Love", "assets/browse/browsecat26.jpg", "e84393"),
    Browsecat("Trending", "assets/browse/browsecat36.jpg", "6c5ce7"),
    Browsecat("Mood", "assets/browse/browsecat28.jpg", "fab1a0"),
    Browsecat("Party", "assets/browse/browsecat29.jpg", "55efc4"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff191414),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      top: 20,
                      bottom: 5,
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Search",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 30,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20,bottom: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: ListTile(
                        leading: Icon(
                          Icons.search,
                          size: 30,
                          color: Colors.black,
                        ),
                        title: Text(
                          "Artists, Songs or Podcasts",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ), // Optional for text color
                        ),
                        trailing: Icon(
                          Icons.mic_none_rounded,
                          size: 30,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Column(

                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Stack(
                          children: [
                            Container(
                              height: 70,
                              width: MediaQuery.of(context).size.width / 2.2,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Color(0xff1dc1af),
                              ),
                            ),
                            Positioned(
                              left: 17,
                              top: 13,
                              child: Container(
                                width: 100,
                                child: Text(
                                  "Malayalam",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 17,
                                    height: 1.1,
                                  ),
                                  maxLines: 2,
                                ),
                              ),
                            ),
                            Positioned(
                              right: -7,
                              bottom: 3,
                              child: Container(
                                height: 58,
                                width: 58,
                                child: Transform.rotate(
                                  angle: 0.28,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: Image.asset(
                                      "assets/browse/browsecat43.jpg",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Stack(
                          children: [
                            Container(
                              height: 70,
                              width: MediaQuery.of(context).size.width / 2.2,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Color(0xffc11d7f),
                              ),
                            ),
                            Positioned(
                              left: 17,
                              top: 13,
                              child: Container(
                                width: 100,
                                child: Text(
                                  "Tamil",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 17,
                                    height: 1.1,
                                  ),
                                  maxLines: 2,
                                ),
                              ),
                            ),
                            Positioned(
                              right: -7,
                              bottom: 3,
                              child: Container(
                                height: 58,
                                width: 58,
                                child: Transform.rotate(
                                  angle: 0.28,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: Image.asset(
                                      "assets/browse/browsecat37.jpg",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Stack(
                            children: [
                              Container(
                                height: 70,
                                width: MediaQuery.of(context).size.width / 2.2,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Color(0xff1d6ac1),
                                ),
                              ),
                              Positioned(
                                left: 17,
                                top: 13,
                                child: Container(
                                  width: 100,
                                  child: Text(
                                    "Telungu",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 17,
                                      height: 1.1,
                                    ),
                                    maxLines: 2,
                                  ),
                                ),
                              ),
                              Positioned(
                                right: -7,
                                bottom: 3,
                                child: Container(
                                  height: 58,
                                  width: 58,
                                  child: Transform.rotate(
                                    angle: 0.28,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: Image.asset(
                                        "assets/browse/browsecat57.jpg",
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Stack(
                            children: [
                              Container(
                                height: 70,
                                width: MediaQuery.of(context).size.width / 2.2,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Color(0xffb220e3),
                                ),
                              ),
                              Positioned(
                                left: 17,
                                top: 13,
                                child: Container(
                                  width: 100,
                                  child: Text(
                                    "Hindi",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 17,
                                      height: 1.1,
                                    ),
                                    maxLines: 2,
                                  ),
                                ),
                              ),
                              Positioned(
                                right: -7,
                                bottom: 3,
                                child: Container(
                                  height: 58,
                                  width: 58,
                                  child: Transform.rotate(
                                    angle: 0.28,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: Image.asset(
                                        "assets/browse/browsecat55.jpg",
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 18, bottom: 5),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Discover something new",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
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
                                            child: VideoPlayer(
                                              _controller,
                                            ),
                                          ),
                                        )
                                            : Center(
                                          child:
                                          CircularProgressIndicator(),
                                        ),
                                      ),

                                      Positioned(
                                        bottom: 10,
                                        left: 20,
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
                                        padding: const EdgeInsets.only(
                                          left: 22.0,
                                        ),
                                        child: Container(
                                          height: 227,
                                          width:
                                          MediaQuery.of(
                                            context,
                                          ).size.width *
                                              0.27,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          clipBehavior: Clip
                                              .hardEdge, // Ensure content respects rounded corners
                                          child:
                                          _controller2.value.isInitialized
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
                                        left: 27,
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
                                        padding: const EdgeInsets.only(
                                          left: 20.0,
                                        ),
                                        child: Container(
                                          height: 227,
                                          width:
                                          MediaQuery.of(
                                            context,
                                          ).size.width *
                                              0.27,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          clipBehavior: Clip
                                              .hardEdge, // Ensure content respects rounded corners
                                          child:
                                          _controller3.value.isInitialized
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
                                        left: 30,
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
                ],
              ),

              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                child: AlignedGridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: cat.length,
                  itemBuilder: (context, index) {
                    return Stack(
                      children: [
                        Container(
                          height: 85,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Color(int.parse("0xff${cat[index].clr}")),
                          ),
                        ),
                        Positioned(
                          left: 17,
                          top: 13,
                          child: Container(
                            width: 100,
                            child: Text(
                              cat[index].name ?? '',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 17,
                                height: 1.1,
                              ),
                              maxLines: 2,
                            ),
                          ),
                        ),
                        Positioned(
                          right: -7,
                          bottom: 3,
                          child: Container(
                            height: 58,
                            width: 58,
                            child: Transform.rotate(
                              angle: 0.28,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: Image.asset(
                                  cat[index].img ?? '',
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Browsecat {
  String? name, img, clr;
  Browsecat(this.name, this.img, this.clr);
}
