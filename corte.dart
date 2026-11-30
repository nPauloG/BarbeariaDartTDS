import 'servico.dart';

class Corte extends Servico {
  static const double precoBase = 35.0;

  Corte({
    required super.idServico,
    required super.diaHorario,
    required super.cliente,
    super.observacao,
  }) : super(preco: precoBase, nomeServico: 'Corte');
}
