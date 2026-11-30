import 'servico.dart';

class Sobrancelha extends Servico {
  static const double precoBase = 15.0;

  Sobrancelha({
    required super.idServico,
    required super.diaHorario,
    required super.cliente,
    super.observacao,
  }) : super(preco: precoBase, nomeServico: 'Sobrancelha');
}
