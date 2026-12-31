import 'package:material_ui/material_ui.dart';

import 'repositories/agri_repository.dart';
import 'screens/repository_home_screen.dart';

void main() {
  runApp(AgriApp(repository: AgriRepository()));
}

class AgriApp extends StatelessWidget {
  final AgriRepository repository;

  const AgriApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agricultural Data Repository',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true),
      home: RepositoryHomeScreen(repository: repository),
    );
  }
}
