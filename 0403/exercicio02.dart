Future<String> buscarUsuario() {
  return Future.delayed(Duration(seconds: 2), () => 'Maria Silva');
    //throw Exception('Erro ao buscar usuário');
}

Future<void> main() async {
  try {
    String retorno = await buscarUsuario();
    print(retorno);
  } catch (erro) {
    print('Ocorreu um erro: $erro');
  }
}
