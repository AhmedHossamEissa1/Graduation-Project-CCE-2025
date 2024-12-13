import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/recording/recording_cubit.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/record_button_body.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomRecordButton extends StatelessWidget {
  const CustomRecordButton({
    super.key,
    this.shadows = const [
      BoxShadow(
        color: Color.fromARGB(255, 212, 212, 212),
        blurRadius: 10,
        offset: Offset(0, 0),
      ),
    ],
    this.color = kPrimaryColor,
    required this.onPressed,
  });

  final List<BoxShadow>? shadows;
  final Color? color;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecordingCubit, RecordingState>(
      builder: (context, state) {
        return ButtonBody(
          shadows: shadows,
          color: color,
          onPressed: state is RecordingInProgress
              ? BlocProvider.of<RecordingCubit>(context).stopRecording
              : onPressed,
          childWidget: RecordButtonBody(
            text: state is RecordingInProgress
                ? S.of(context).Stop
                : S.of(context).Record,
          ),
        );
      },
    );
  }
}

class ButtonBody extends StatelessWidget {
  const ButtonBody({
    super.key,
    required this.shadows,
    required this.color,
    required this.onPressed,
    required this.childWidget,
  });

  final List<BoxShadow>? shadows;
  final Color? color;
  final void Function()? onPressed;
  final Widget childWidget;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          boxShadow: shadows,
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color, // Set the background color
            elevation: 0, // Disable default elevation to avoid stacking shadows
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: onPressed ?? () {},
          child: childWidget,
        ),
      ),
    );
  }
}
