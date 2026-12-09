
import 'package:material_ui/material_ui.dart';
import 'pages/numbers_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Number Generator',
      debugShowCheckedModeBanner: false,
      home: NumbersPage(),
    );
  }
}
