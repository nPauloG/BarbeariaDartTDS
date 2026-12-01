import 'package:material_ui/material_ui.dart';

import '../data/dados_exemplo.dart';
import '../data/repositorio.dart';
import '../models/servico.dart';
import '../utils/icones.dart';
import 'detalhes_page.dart';
import 'formulario_page.dart';

class ListaServicosPage extends StatefulWidget {
  const ListaServicosPage({super.key});

  @override
  State<ListaServicosPage> createState() => _ListaServicosPageState();
}

class _ListaServicosPageState extends State<ListaServicosPage> {
  final _repo = Repositorio();
  List<Servico> _servicos = [];
  bool _carregando = true;
  String _busca = '';

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    var lista = await _repo.carregar();
    if (lista == null) {
      // Primeiro uso: começa com os 5 objetos de exemplo
      lista = servicosExemplo();
      await _repo.salvar(lista);
    }
    setState(() {
      _servicos = lista!;
      _carregando = false;
    });
  }

  Future<void> _novo() async {
    final novo = await Navigator.push<Servico>(
      context,
      MaterialPageRoute(builder: (_) => const FormularioPage()),
    );
    if (novo == null) return;

    setState(() => _servicos.add(novo));
    await _repo.salvar(_servicos);
  }

  Future<void> _remover(Servico s) async {
    // Regra de negócio do sistema
    if (!s.podeCancelar()) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Só é possível cancelar com 2 horas de antecedência.'),
      ));
      return;
    }

    final confirmou = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remover serviço'),
        content: Text('Remover ${s.nomeServico} de ${s.cliente.nome}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Remover'),
          ),
        ],
      ),
    );
    if (confirmou != true) return;

    setState(() => _servicos.remove(s));
    await _repo.salvar(_servicos);
  }

  @override
  Widget build(BuildContext context) {
    final busca = _busca.toLowerCase();
    // Busca por cliente ou serviço, ordenado por data/horário
    final visiveis = _servicos
        .where((s) =>
            s.cliente.nome.toLowerCase().contains(busca) ||
            s.nomeServico.toLowerCase().contains(busca))
        .toList()
      ..sort((a, b) => a.diaHorario.compareTo(b.diaHorario));

    final total = _servicos.fold<double>(0, (soma, s) => soma + s.preco);

    return Scaffold(
      appBar: AppBar(title: const Text('Barbearia')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _novo,
        icon: const Icon(Icons.add),
        label: const Text('Agendar'),
      ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Resumo no topo
                Card(
                  margin: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _resumo('Serviços', '${_servicos.length}'),
                        _resumo('Total',
                            'R\$ ${total.toStringAsFixed(2).replaceAll('.', ',')}'),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: TextField(
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: 'Buscar por cliente ou serviço',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (v) => setState(() => _busca = v),
                  ),
                ),
                Expanded(
                  child: visiveis.isEmpty
                      ? const Center(child: Text('Nenhum serviço encontrado'))
                      : ListView.builder(
                          itemCount: visiveis.length,
                          itemBuilder: (context, i) {
                            final s = visiveis[i];
                            return Card(
                              child: ListTile(
                                leading: CircleAvatar(
                                  child: Icon(iconeDoServico(s)),
                                ),
                                title: Text(s.nomeServico),
                                subtitle: Text(
                                    '${s.cliente.nome}\n${s.diaHorarioFormatado}'),
                                isThreeLine: true,
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(s.precoFormatado),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline),
                                      onPressed: () => _remover(s),
                                    ),
                                  ],
                                ),
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DetalhesPage(servico: s),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }

  Widget _resumo(String rotulo, String valor) {
    return Column(
      children: [
        Text(rotulo, style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: 4),
        Text(valor, style: Theme.of(context).textTheme.titleLarge),
      ],
    );
  }
}
