import 'package:flutter/material.dart';
import 'package:tellme/Customs/build_icon_item.dart';
import 'package:tellme/Utils/audio_player.dart';

import '../Utils/Constants/MyColors.dart';

class ItemsListScreen extends StatelessWidget {
  const ItemsListScreen(
      {super.key, required this.ImagesPath, required this.onPressResponses});

  final List<String> ImagesPath;
  final List<String> onPressResponses;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: Mycolors.backgroundGradient),
      child: Padding(
        padding: EdgeInsets.only(
            top: MediaQuery.of(context).size.height * 0.15,
            left: 20,
            right: 20),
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
              itemBuilder: (context, index) {
                final imageIndex = index % ImagesPath.length;
                return GestureDetector(
                  onTap: () async {
                    AudioPlayerClass()
                        .playAudio(context, onPressResponses[index]);
                  },
                  // onLongPress: () async {
                  //   final result = await showMenu(
                  //     context: context,
                  //     position: const RelativeRect.fromLTRB(
                  //         100, 200, 100, 100), // Adjust menu position
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(12),
                  //     ),
                  //     items: [
                  //       const PopupMenuItem(
                  //         value: 'edit',
                  //         child: Row(
                  //           children: [
                  //             Icon(Icons.edit, color: Colors.blue), // Edit Icon
                  //             SizedBox(width: 10),
                  //             Text("Edit", style: TextStyle(fontSize: 16)),
                  //           ],
                  //         ),
                  //       ),
                  //       const PopupMenuItem(
                  //         value: 'delete',
                  //         child: Row(
                  //           children: [
                  //             Icon(Icons.delete,
                  //                 color: Colors.red), // Delete Icon
                  //             SizedBox(width: 10),
                  //             Text("Delete", style: TextStyle(fontSize: 16)),
                  //           ],
                  //         ),
                  //       ),
                  //     ],
                  //   );
                  //
                  //   if (result != null) {
                  //     print("User selected: $result");
                  //     if (result == 'edit') {
                  //     } else if (result == 'delete') {}
                  //   }
                  // },
                  child: BuildIconItem().buildIconItem(ImagesPath[imageIndex]),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
