import 'dart:async';

Future<String> buscarDadosRapido() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Dados recebidos';
}

Future<String> buscarDadosLentos() async {
  await Future.delayed(Duration(seconds: 5));
  return 'Dados recebidos';
}

Future<void> main() async {
  try {
    final resultado = await buscarDadosLentos().timeout(Duration(seconds: 3));
    print(resultado);
  } on TimeoutException {
    print('Operação demorou muito!');
  } catch (erro) {
    print('Ocorreu um erro: $erro');
  }
  
  try {
    final resultado = await buscarDadosRapido().timeout(Duration(seconds: 3));
    print(resultado);
  } on TimeoutException {
    print('Operação demorou muito!');
  } catch (erro) {
    print('Ocorreu um erro: $erro');
  }
}
