import 'package:flutter/material.dart';
import 'package:tellme/Customs/w_build_icon_item.dart';
import 'package:tellme/Utils/audio_player.dart';

import '../Utils/Constants/MyColors.dart';

class WItemsListScreen extends StatelessWidget {
  const WItemsListScreen(
      {super.key, required this.ImagesPath, required this.onPressResponses});

  final List<String> ImagesPath;
  final List<String> onPressResponses;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: Mycolors.backgroundGradient),
      child: Padding(
        padding: EdgeInsets.all(
          MediaQuery.of(context).size.height * 0.14,
        ),
        child: Center(
          child: InteractiveViewer(
            panAxis: PanAxis.free,
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, // Number of columns in the grid
                crossAxisSpacing: 0, // Space between columns
                mainAxisSpacing: 0, // Space between rows
                childAspectRatio: 1, // Aspect ratio of each item
              ),
              itemCount: ImagesPath.length,
              // Number of items in the grid (3 columns * 10 rows)
              itemBuilder: (context, index) {
                final imageIndex = index % ImagesPath.length;
                return GestureDetector(
                    onTap: () async {
                      AudioPlayerClass()
                          .playAudio(context, onPressResponses[index]);
                      // print(_playAudio(OnPressResponses().onPressResponses[index]));
                    },
                    child:
                        WBuildIconItem().buildIconItem(ImagesPath[imageIndex]));
              },
            ),
          ),
        ),
      ),
    );
  }
}
