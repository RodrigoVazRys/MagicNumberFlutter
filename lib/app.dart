import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart'; // kIsWeb
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/kaze_theme.dart';
import 'features/magic_number/presentation/viewmodels/magic_number_viewmodel.dart';
import 'features/magic_number/presentation/views/magic_number_view.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<MagicNumberViewModel>(
          create: (_) => MagicNumberViewModel(),
        ),
      ],
      child: MaterialApp(
        title: 'Magic Number',
        debugShowCheckedModeBanner: false,
        theme: KazeTheme.dark,

        // --- DevicePreview hooks (solo tienen efecto cuando kIsWeb == true) ---
        locale: kIsWeb ? DevicePreview.locale(context) : null,
        builder: kIsWeb ? DevicePreview.appBuilder : null,
        home: const MagicNumberView(),
      ),
    );
  }
}
