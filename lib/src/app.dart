import 'package:material_ui/material_ui.dart';

import 'ui/theme.dart';
import 'ui/till_screen.dart';

class TillApp extends StatelessWidget {
  const TillApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cafe El Nakheel - till',
      debugShowCheckedModeBanner: false,
      theme: tillTheme(),
      home: const TillScreen(),
    );
  }
}
