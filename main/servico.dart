import 'barba.dart';
import 'cliente.dart';
import 'corte.dart';
import 'plano.dart';
import 'sobrancelha.dart';

abstract class Servico {
  final int idServico; // Identificação do serviço
  final DateTime diaHorario; // Data e horário do serviço
  final String nomeServico; // Nome do serviço
  final Cliente cliente; // Quem agendou
  String? observacao; // Pode ser nulo (campo opcional)
  double _preco; // Privado: só se lê pelo get

  Servico({
    required this.idServico,
    required double preco,
    required this.diaHorario,
    required this.nomeServico,
    required this.cliente,
    this.observacao,
  })  : assert(preco >= 0, 'O preço não pode ser negativo'),
        _preco = preco;

  double get preco => _preco;

  /// Regra de negócio: não dá para cancelar um serviço que começa
  /// em menos de 2 horas. Serviços já passados podem ser removidos
  /// (limpeza do histórico).
  bool podeCancelar() {
    final falta = diaHorario.difference(DateTime.now());
    return falta.isNegative || falta.inHours >= 2;
  }

  /// Texto extra mostrado nos detalhes (o Plano sobrescreve).
  String get detalheExtra => '';

  String get precoFormatado =>
      'R\$ ${_preco.toStringAsFixed(2).replaceAll('.', ',')}';

  String get diaHorarioFormatado {
    String d(int n) => n.toString().padLeft(2, '0');
    return '${d(diaHorario.day)}/${d(diaHorario.month)}/${diaHorario.year} '
        '${d(diaHorario.hour)}:${d(diaHorario.minute)}';
  }

  Map<String, dynamic> toMap() => {
        'tipo': nomeServico,
        'idServico': idServico,
        'diaHorario': diaHorario.toIso8601String(),
        'cliente': cliente.toMap(),
        'observacao': observacao,
      };

  /// Recria o objeto certo (Corte, Barba...) a partir do que foi salvo.
  factory Servico.fromMap(Map<String, dynamic> map) {
    final id = map['idServico'] as int;
    final dia = DateTime.parse(map['diaHorario'] as String);
    final cliente = Cliente.fromMap(map['cliente'] as Map<String, dynamic>);
    final obs = map['observacao'] as String?;

    return switch (map['tipo']) {
      'Corte' => Corte(
          idServico: id, diaHorario: dia, cliente: cliente, observacao: obs),
      'Barba' => Barba(
          idServico: id, diaHorario: dia, cliente: cliente, observacao: obs),
      'Sobrancelha' => Sobrancelha(
          idServico: id, diaHorario: dia, cliente: cliente, observacao: obs),
      'Plano' => Plano(
          idServico: id,
          diaHorario: dia,
          cliente: cliente,
          observacao: obs,
          quantidadeMes: map['quantidadeMes'] as int),
      _ => throw ArgumentError('Tipo de serviço desconhecido'),
    };
  }
}
