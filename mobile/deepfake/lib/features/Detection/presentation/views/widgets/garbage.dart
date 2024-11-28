import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/garbage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Garbage extends StatelessWidget {
  const Garbage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5), color: Colors.white),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                  onPressed: () {},
                  icon: Image.asset(Assets.assetsImagesCarbonPlayFilled)),
              Text(overflow: TextOverflow.clip, '"Sherien Mashrabtesh"'),
              SizedBox(
                width: 40,
              ),
              Container(
                child: Center(
                    child: Text(
                  "Fake!",
                  style: Styles.textStyle14,
                )),
                width: 50,
                height: 30,
                decoration: BoxDecoration(
                    color: Colors.red, borderRadius: BorderRadius.circular(10)),
              ),
              IconButton(onPressed: () {}, icon: Icon(Icons.delete))
            ],
          ),
          Text("December 04,2023 11:27 AM")
        ],
      ),
    );
  }
}
