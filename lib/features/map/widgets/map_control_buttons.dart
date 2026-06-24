import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../shared/widgets/glass_icon_button.dart';

class MapControlButtons extends StatelessWidget {
  const MapControlButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GlassIconButton(icon: FontAwesomeIcons.layerGroup, onTap: () {}, size: 46),
        const SizedBox(height: 12),
        GlassIconButton(icon: FontAwesomeIcons.locationCrosshairs, onTap: () {}, size: 46),
        const SizedBox(height: 12),
        GlassIconButton(icon: FontAwesomeIcons.handPointer, onTap: () {}, size: 46),
      ],
    );
  }
}
