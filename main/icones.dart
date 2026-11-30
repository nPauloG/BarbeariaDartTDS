import 'package:flutter/material.dart';

import '../models/servico.dart';

/// Ícone por categoria de serviço.
IconData iconeDoServico(Servico s) {
  switch (s.nomeServico) {
    case 'Corte':
      return Icons.content_cut;
    case 'Barba':
      return Icons.face;
    case 'Sobrancelha':
      return Icons.visibility;
    case 'Plano':
      return Icons.card_membership;
    default:
      return Icons.build;
  }
}
