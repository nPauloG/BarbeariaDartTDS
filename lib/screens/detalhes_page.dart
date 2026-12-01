import 'package:material_ui/material_ui.dart';

import '../models/servico.dart';
import '../utils/icones.dart';

class DetalhesPage extends StatelessWidget {
  final Servico servico; // recebido da tela anterior

  const DetalhesPage({super.key, required this.servico});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes')),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Card(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _linha(iconeDoServico(servico), 'Serviço', servico.nomeServico),
              _linha(Icons.attach_money, 'Valor', servico.precoFormatado),
              _linha(Icons.event, 'Data e horário', servico.diaHorarioFormatado),
              _linha(Icons.person, 'Cliente', servico.cliente.nome),
              _linha(Icons.phone, 'Telefone', servico.cliente.telefone),
              if (servico.detalheExtra.isNotEmpty)
                _linha(Icons.repeat, 'Plano', servico.detalheExtra),
              _linha(Icons.notes, 'Observação', servico.observacao ?? '—'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _linha(IconData icone, String rotulo, String valor) {
    return ListTile(
      leading: Icon(icone),
      title: Text(rotulo),
      subtitle: Text(valor),
    );
  }
}
