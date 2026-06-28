import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/screens/jyotisham_astro/widget/text/custom_text_regular.dart';
import '../../../../utils/dimensions.dart';

class CustomTableTwoRowWidget extends StatelessWidget {
  final String title;
  final String data;
  final Color? color;

  const CustomTableTwoRowWidget({
    super.key,
    required this.title,
    required this.data,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color ?? Colors.white, // Apply background color if provided
      padding: const EdgeInsets.symmetric(
        vertical: Dimensions.paddingSizeSmall,
        horizontal: Dimensions.paddingSizeSmall,
      ),
      child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Using Text widgets to decide if the content fits in a single row
          final textPainter = TextPainter(
            text: TextSpan(
              text: data,
              style: const TextStyle(fontSize: 14),
            ),
            maxLines: 1,
            textDirection: TextDirection.ltr,
          );
          textPainter.layout(maxWidth: constraints.maxWidth * 0.6);

          final isSingleLine = textPainter.didExceedMaxLines == false;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 10,
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  if (isSingleLine)
                    Expanded(
                      flex: 7,
                      child: Text(
                        data,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ),
                ],
              ),
              if (!isSingleLine)
                Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(
                    data,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ),
            ],
          );
        },
      ),
    )
    );
  }
}
