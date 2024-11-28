import 'package:auto_size_text/auto_size_text.dart';
import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/Detection/Data/Models/sound_card_model.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/garbage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SoundCard extends StatelessWidget {
  final SoundCardModel soundCardModel;
  const SoundCard({
    super.key, required this.soundCardModel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 90,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              decoration: BoxDecoration(
                  color: soundCardModel.color,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomLeft: Radius.circular(10))),
              width: 20,
            ),
            IconButton(
                onPressed: () {},
                icon: Image.asset(Assets.assetsImagesCarbonPlayFilled)),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 130,
                  child: AutoSizeText(
                    soundCardModel.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: AutoSizeText(
                    style: TextStyle(color: Color(0xff464646), fontSize: 10),
                    soundCardModel.date,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 30, left: 5),
              child: Row(
                children: [
                  Container(
                    child: Center(
                        child: Text(
                      soundCardModel.fakeOrReal,
                      style: Styles.textStyle14,
                    )),
                    width: 50,
                    height: 30,
                    decoration: BoxDecoration(
                        color: soundCardModel.color, borderRadius: BorderRadius.circular(10)),
                  ),
                  IconButton(onPressed: () {}, icon: Icon(Icons.delete)),
                ],
              ),
            )
          ],
        ));
  }
}
