import 'package:material_ui/material_ui.dart';

import 'screens/lista_servicos_page.dart';

void main() {
  runApp(const BarbeariaApp());
}

class BarbeariaApp extends StatelessWidget {
  const BarbeariaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Barbearia',
      debugShowCheckedModeBanner: false,
      // Tema próprio: escuro com tom dourado
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC89B3C),
          brightness: Brightness.dark,
        ),
      ),
      home: const ListaServicosPage(),
    );
  }
}
