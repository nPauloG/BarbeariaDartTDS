import 'corte.dart';
import 'servico.dart';

class Plano extends Servico {
  static const double desconto = 0.20; // 20% sobre o corte avulso

  final int quantidadeMes; // vezes por mês para usufruir do plano

  Plano({
    required super.idServico,
    required super.diaHorario,
    required super.cliente,
    required this.quantidadeMes,
    super.observacao,
  })  : assert(quantidadeMes > 0, 'A quantidade deve ser maior que 0'),
        super(preco: calcularPreco(quantidadeMes), nomeServico: 'Plano');

  /// O preço do plano é definido diferente dos outros serviços:
  /// depende da quantidade mensal e recebe desconto.
  static double calcularPreco(int quantidade) =>
      quantidade * Corte.precoBase * (1 - desconto);

  @override
  String get detalheExtra => '$quantidadeMes vez(es) por mês';

  @override
  Map<String, dynamic> toMap() => {
        ...super.toMap(),
        'quantidadeMes': quantidadeMes,
      };
}
