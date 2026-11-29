import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

/// Root widget of the app; screens are attached here as presentation is built out.
class MainApp extends StatelessWidget {
  /// Creates the immutable root widget.
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('Hello World!'),
        ),
      ),
    );
  }
}
