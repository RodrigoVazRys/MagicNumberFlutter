import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'app.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: kIsWeb,
      defaultDevice: Devices.ios.iPhone13,
      tools: const [
        ...DevicePreview.defaultTools,
      ],
      builder: (_) => const App(),
    ),
  );
}
