import 'servico.dart';

class Barba extends Servico {
  static const double precoBase = 25.0;

  Barba({
    required super.idServico,
    required super.diaHorario,
    required super.cliente,
    super.observacao,
  }) : super(preco: precoBase, nomeServico: 'Barba');
}
