Future<String> autenticar() async {
  await Future.delayed(Duration(seconds: 1));
  return 'token_banana';
}

Future<Map<String, dynamic>> buscarPerfil(String token) async {
  await Future.delayed(Duration(seconds: 1));

  return {
    'id': 1,
    'nome': 'Maria Silva',
    'email': 'maria_silva@gmail.com'
  };
}

Future<List<String>> buscarPedidos(int userId) async {
  await Future.delayed(Duration(seconds: 1));

  return [
    'Pedido #1001'
  ];
}

Future<void> main() async {
  try {
    final token = await autenticar();  
    final perfil = await buscarPerfil(token);  
    final pedidos = await buscarPedidos(perfil['id']);

    print('Token: $token');
    print('Perfil: $perfil');
    print('Pedidos: $pedidos');
  } catch (erro) {
    print('Erro: $erro');
  }
}