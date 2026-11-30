import '../models/barba.dart';
import '../models/cliente.dart';
import '../models/corte.dart';
import '../models/plano.dart';
import '../models/servico.dart';
import '../models/sobrancelha.dart';

/// Lista inicial com 5 objetos (usada na E1 e no primeiro uso da E2).
List<Servico> servicosExemplo() {
  final agora = DateTime.now();
  return [
    Corte(
      idServico: 1,
      diaHorario: agora.add(const Duration(days: 1)),
      cliente: Cliente(id: 1, nome: 'João Silva', telefone: '(22) 99999-1111'),
      observacao: 'Degradê na régua',
    ),
    Barba(
      idServico: 2,
      diaHorario: agora.add(const Duration(days: 2)),
      cliente: Cliente(id: 2, nome: 'Pedro Alves', telefone: '(22) 99999-2222'),
    ),
    Sobrancelha(
      idServico: 3,
      diaHorario: agora.subtract(const Duration(days: 1)),
      cliente: Cliente(id: 3, nome: 'Lucas Souza', telefone: '(22) 99999-3333'),
    ),
    Plano(
      idServico: 4,
      diaHorario: agora.add(const Duration(days: 3)),
      cliente: Cliente(id: 4, nome: 'Marcos Lima', telefone: '(22) 99999-4444'),
      quantidadeMes: 4,
    ),
    Corte(
      idServico: 5,
      diaHorario: agora.add(const Duration(days: 5)),
      cliente: Cliente(id: 5, nome: 'Rafael Costa', telefone: '(22) 99999-5555'),
      observacao: 'Tesoura nas laterais',
    ),
  ];
}
