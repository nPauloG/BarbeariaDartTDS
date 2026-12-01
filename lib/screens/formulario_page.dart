import 'package:material_ui/material_ui.dart';

import '../models/barba.dart';
import '../models/cliente.dart';
import '../models/corte.dart';
import '../models/plano.dart';
import '../models/servico.dart';
import '../models/sobrancelha.dart';

class FormularioPage extends StatefulWidget {
  const FormularioPage({super.key});

  @override
  State<FormularioPage> createState() => _FormularioPageState();
}

class _FormularioPageState extends State<FormularioPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _telefoneCtrl = TextEditingController();
  final _obsCtrl = TextEditingController();
  final _qtdCtrl = TextEditingController();

  String _tipo = 'Corte';
  DateTime? _diaHorario;
  String? _erroData;

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _telefoneCtrl.dispose();
    _obsCtrl.dispose();
    _qtdCtrl.dispose();
    super.dispose();
  }

  Future<void> _escolherDataHora() async {
    final agora = DateTime.now();
    final data = await showDatePicker(
      context: context,
      initialDate: agora,
      firstDate: agora,
      lastDate: agora.add(const Duration(days: 365)),
    );
    if (data == null || !mounted) return;

    final hora = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(agora),
    );
    if (hora == null) return;

    setState(() {
      _diaHorario = DateTime(data.year, data.month, data.day, hora.hour, hora.minute);
      _erroData = null;
    });
  }

  void _salvar() {
    final camposOk = _formKey.currentState!.validate();

    String? erroData;
    if (_diaHorario == null) {
      erroData = 'Escolha a data e o horário';
    } else if (_diaHorario!.isBefore(DateTime.now())) {
      erroData = 'A data não pode estar no passado';
    }
    setState(() => _erroData = erroData);
    if (!camposOk || erroData != null) return;

    final id = DateTime.now().millisecondsSinceEpoch;
    final cliente = Cliente(
      id: id,
      nome: _nomeCtrl.text.trim(),
      telefone: _telefoneCtrl.text.trim(),
    );
    final obs = _obsCtrl.text.trim().isEmpty ? null : _obsCtrl.text.trim();

    final Servico novo = switch (_tipo) {
      'Corte' => Corte(
          idServico: id, diaHorario: _diaHorario!, cliente: cliente, observacao: obs),
      'Barba' => Barba(
          idServico: id, diaHorario: _diaHorario!, cliente: cliente, observacao: obs),
      'Sobrancelha' => Sobrancelha(
          idServico: id, diaHorario: _diaHorario!, cliente: cliente, observacao: obs),
      _ => Plano(
          idServico: id,
          diaHorario: _diaHorario!,
          cliente: cliente,
          observacao: obs,
          quantidadeMes: int.parse(_qtdCtrl.text.trim())),
    };

    Navigator.pop(context, novo); // devolve o novo item para a lista
  }

  String get _dataTexto {
    final d = _diaHorario;
    if (d == null) return 'Escolher data e horário';
    String n(int v) => v.toString().padLeft(2, '0');
    return '${n(d.day)}/${n(d.month)}/${d.year} ${n(d.hour)}:${n(d.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agendar serviço')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _tipo,
                decoration: const InputDecoration(
                  labelText: 'Tipo de serviço',
                  border: OutlineInputBorder(),
                ),
                items: const ['Corte', 'Barba', 'Sobrancelha', 'Plano']
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (v) => setState(() => _tipo = v!),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nomeCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nome do cliente',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'O nome não pode ficar vazio'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _telefoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Telefone',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  final digitos = (v ?? '').replaceAll(RegExp(r'\D'), '');
                  return digitos.length < 8 ? 'Informe um telefone válido' : null;
                },
              ),
              const SizedBox(height: 16),
              if (_tipo == 'Plano') ...[
                TextFormField(
                  controller: _qtdCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Quantidade de vezes por mês',
                    helperText: _qtdCtrl.text.isNotEmpty &&
                            int.tryParse(_qtdCtrl.text) != null &&
                            int.parse(_qtdCtrl.text) > 0
                        ? 'Valor do plano: R\$ ${Plano.calcularPreco(int.parse(_qtdCtrl.text)).toStringAsFixed(2).replaceAll('.', ',')}'
                        : null,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (_) => setState(() {}),
                  validator: (v) {
                    final n = int.tryParse((v ?? '').trim());
                    if (n == null) return 'Digite um número';
                    if (n <= 0) return 'A quantidade deve ser maior que 0';
                    if (n > 30) return 'No máximo 30 vezes por mês';
                    return null;
                  },
                ),
                const SizedBox(height: 16),
              ],
              OutlinedButton.icon(
                onPressed: _escolherDataHora,
                icon: const Icon(Icons.event),
                label: Text(_dataTexto),
              ),
              if (_erroData != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6, left: 12),
                  child: Text(
                    _erroData!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                      fontSize: 12,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _obsCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Observação (opcional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(onPressed: _salvar, child: const Text('Salvar')),
            ],
          ),
        ),
      ),
    );
  }
}
