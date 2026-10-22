import 'package:dicebear_core/dicebear_core.dart';
import 'package:dicebear_styles/adventurer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as flutter;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:move_app/core/appcolors.dart';

class AvatarPicker extends StatefulWidget {
  final ValueChanged<String> onAvatarSelected;

  const AvatarPicker({super.key, required this.onAvatarSelected});

  @override
  State<AvatarPicker> createState() => _AvatarPickerState();
}

class _AvatarPickerState extends State<AvatarPicker> {
  String? selectedSeed;

  late final Style style = Style.parse(adventurer);

  final List<String> seeds = List.generate(
    12,
    (index) => 'avatar_${index + 1}',
  );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 100.h,

      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,

        itemCount: seeds.length,

        itemBuilder: (context, index) {
          final seed = seeds[index];

          final avatar = Avatar(style, {
            'seed': seed,
            'size': 128,
            'idRandomization': true,
          });

          final isSelected = selectedSeed == seed;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedSeed = seed;
              });

              widget.onAvatarSelected(seed);
            },

            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: const flutter.Color.fromARGB(255, 1, 18, 32),
                  border: Border.all(
                    color: isSelected
                        ? Appcolor.secondarycolor
                        : Colors.grey.shade300,
                    width: isSelected ? 3 : 1,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SvgPicture.string(
                  avatar.svg,
                  width: 90,
                  height: 90,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
