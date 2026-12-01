// E1: só a lista na tela. Rode com: flutter run -t lib/main_e1.dart
import 'package:material_ui/material_ui.dart';

import 'data/dados_exemplo.dart';
import 'models/servico.dart';
import 'utils/icones.dart';

void main() {
  runApp(const MaterialApp(home: ListaE1()));
}

class ListaE1 extends StatelessWidget {
  const ListaE1({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Servico> servicos = servicosExemplo();

    return Scaffold(
      appBar: AppBar(title: const Text('Barbearia')),
      body: ListView.builder(
        itemCount: servicos.length,
        itemBuilder: (context, i) {
          final s = servicos[i];
          return Card(
            child: ListTile(
              leading: Icon(iconeDoServico(s)),
              title: Text('${s.nomeServico} - ${s.cliente.nome}'),
              subtitle: Text(s.diaHorarioFormatado),
              trailing: Text(s.precoFormatado),
            ),
          );
        },
      ),
    );
  }
}
