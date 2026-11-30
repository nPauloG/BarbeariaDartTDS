import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/servico.dart';

/// Salva e carrega a lista no aparelho com shared_preferences.
class Repositorio {
  static const _chave = 'servicos';

  /// Retorna null se nunca foi salvo nada (primeiro uso).
  Future<List<Servico>?> carregar() async {
    final prefs = await SharedPreferences.getInstance();
    final texto = prefs.getString(_chave);
    if (texto == null) return null;

    final lista = jsonDecode(texto) as List<dynamic>;
    return lista
        .map((e) => Servico.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> salvar(List<Servico> servicos) async {
    final prefs = await SharedPreferences.getInstance();
    final texto = jsonEncode(servicos.map((s) => s.toMap()).toList());
    await prefs.setString(_chave, texto);
  }
}
