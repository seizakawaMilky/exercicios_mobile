import 'dart:async';
import 'dart:math';

Future<String> autenticarUsuario(String usuario, String senha) async {
  try {
    print('Autenticando $usuario...');
    await Future.delayed(Duration(seconds: 1)); 
    if (usuario == 'admin' && senha == '1234') {
      print('Autenticação bem-sucedida.');
      return 'token_de_autenticacao_ABC123';
    } else {
      throw Exception('Usuário ou senha inválidos.');
    }
  } catch (erro) {
    rethrow;
  }
}

Future<String> buscarFonte1(String token) async {
  await Future.delayed(Duration(seconds: 2));
  if (Random().nextBool()) throw Exception('Erro na Fonte 1');
  return 'Dados da Fonte 1';
}

Future<String> buscarFonte2(String token) async {
  await Future.delayed(Duration(seconds: 3));
  return 'Dados da Fonte 2';
}

Future<List<String?>> buscarDadosEmParalelo(String token) async {
  try {
    return await Future.wait([
      buscarFonte1(token)
          .then<String?>((value) => value)
          .catchError((erro) {
            print('Falha Fonte 1: $erro');
            return null;
          }),
      buscarFonte2(token)
          .then<String?>((value) => value)
          .catchError((erro) {
            print('Falha Fonte 2: $erro');
            return null;
          }),
    ]);
  } catch (erro) {
    print('Erro ao buscar dados: $erro');
    return [null, null];
  }
}

Stream<String> streamAtualizacoes() async* {
  int contador = 0;
  while (contador < 5) {
    await Future.delayed(Duration(seconds: 1));
    if (Random().nextInt(10) > 7) {
      yield 'Erro de atualização detectado';
    } else {
      yield 'Atualização em tempo real #${contador + 1}';
    }
    contador++;
  }
}

Future<void> main() async {
  String usuario = 'admin';
  String senha = '1234';
  
  try {
    String token = await autenticarUsuario(usuario, senha);

    List<String?> dados = await buscarDadosEmParalelo(token);
    print('Dados recebidos: $dados');

    print('Escutando atualizações em tempo real:');
    await for (String atualizacao in streamAtualizacoes()) {
      if (atualizacao.contains('Erro')) {
        print('${atualizacao}');
      } else {
        print('${atualizacao}');
      }
    }

    print('Sistema finalizado com sucesso.');
  } catch (erro) {
    print('Erro crítico no sistema: $erro');
  }
}