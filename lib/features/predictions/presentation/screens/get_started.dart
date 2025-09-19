import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novo_website/core/constants/prefs.dart';
import 'package:novo_website/features/predictions/presentation/screens/predition_quesstionnaries.dart';
import 'package:video_player/video_player.dart';

import '../widgets/prediction_button.dart';

class ApolloScreen extends StatefulWidget {
  const ApolloScreen({Key? key}) : super(key: key);

  @override
  State<ApolloScreen> createState() => _ApolloScreenState();
}

class _ApolloScreenState extends State<ApolloScreen> {
  final CarouselSliderController _carouselController =
      CarouselSliderController();
  late VideoPlayerController _videoController;

  final List<String> _items = [
    'video',
    'assets/images/avenue-815297_1280.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _videoController = VideoPlayerController.networkUrl(
      Uri.parse(
          'https://s3.ap-south-1.amazonaws.com/gene-media-manager-new-prod/healthcoach/media/11c2a5eb-0866-40f9-a1e6-40fd3dc03383_17500830251916403.mp4'),
    )
      ..setLooping(true)
      ..setVolume(0)
      ..initialize().then((_) {
        setState(() {});
        _videoController.play();
      });
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: SizedBox(
        height: screenSize.height,
        width: screenSize.width,
        child: CarouselSlider.builder(
          carouselController: _carouselController,
          itemCount: _items.length,
          options: CarouselOptions(
            autoPlay: true,
            viewportFraction: 1,
            enlargeCenterPage: false,
            autoPlayInterval: const Duration(seconds: 4),
            onPageChanged: (index, reason) {
              if (_items[index] == 'video') {
                if (_videoController.value.isInitialized &&
                    !_videoController.value.isPlaying) {
                  _videoController.play();
                }
              } else {
                _videoController.pause();
              }
            },
          ),
          itemBuilder: (context, index, realIdx) {
            final item = _items[index];

            Widget background = item == 'video'
                ? _videoController.value.isInitialized
                    ? SizedBox.expand(
                        child: FittedBox(
                          fit: BoxFit.cover,
                          clipBehavior: Clip.hardEdge,
                          child: SizedBox(
                            width: _videoController.value.size.width,
                            height: _videoController.value.size.height,
                            child: VideoPlayer(_videoController),
                          ),
                        ),
                      )
                    : const Center(child: CircularProgressIndicator())
                : Image.asset(
                    item,
                    fit: BoxFit.cover,
                    width: screenSize.width,
                    height: screenSize.height,
                  );

            return Stack(
              fit: StackFit.expand,
              children: [
                SizedBox.expand(child: background),

                // Dim overlay
                Container(
                  color: Colors.black.withOpacity(0.2),
                ),

                // Content
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Logo row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(
                              'assets/images/novonordisk_logo.png',
                              width: 80,
                              height: 40,
                            ),
                          ],
                        ),

                        const Spacer(flex: 2),

                        item == 'video'
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    'Apollo',
                                    style: TextStyle(
                                        fontSize: 42,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white),
                                  ),
                                  Text(
                                    'by Novo Nordisk',
                                    style: TextStyle(
                                        fontSize: 18, color: Colors.white),
                                  ),
                                  SizedBox(height: 16),
                                  Text(
                                    'See the expected effect\nof your GLP-1 medicines with comparative graphs',
                                    style: TextStyle(
                                        fontSize: 24,
                                        color: Colors.white,
                                        height: 1.2),
                                  ),
                                  SizedBox(height: 20),
                                  Text(
                                    '*This is intended for patients who are newly prescribed GLP-1',
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.white,
                                        height: 1.2),
                                  ),
                                ],
                              )
                            : const Text(
                                'Learn how GLP-1 treatment can help manage blood sugar, achieve expected weight loss and\nreduce cardiovascular disease risk. Our clinical data allows us to predict outcomes up to 12 months in advance.',
                                style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                    height: 1.2),
                              ),

                        const Spacer(flex: 1),

                        Align(
                          alignment: Alignment.centerRight,
                          child: ActionButton(
                            text: 'Get started',
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const QuestionnaireScreen(),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
