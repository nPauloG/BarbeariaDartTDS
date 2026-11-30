class Cliente {
  final int id; // Identificação do cliente
  String nome; // Nome do cliente
  final String telefone; // Telefone para comunicação

  Cliente({
    required this.id,
    required this.nome,
    required this.telefone,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'nome': nome,
        'telefone': telefone,
      };

  factory Cliente.fromMap(Map<String, dynamic> map) => Cliente(
        id: map['id'] as int,
        nome: map['nome'] as String,
        telefone: map['telefone'] as String,
      );
}
