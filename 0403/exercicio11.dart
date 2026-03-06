import 'dart:async';

Map<String, String> cache = {};

Future<String> buscarDaAPI(String chave) async {
  await Future.delayed(Duration(seconds: 1));

  return 'Valor_da_API_para_$chave';
}

Future<String?> buscarConfiguracao(String chave) async {
  String? valor = cache[chave];

  valor ??= await buscarDaAPI(chave);

  cache[chave] = valor;

  return valor;
}

void main() async {
  print('Buscando chave1...');
  String? valor1 = await buscarConfiguracao('chave1');
  print('Resultado: $valor1');

  print('Buscando chave1 novamente (do cache)...');
  String? valor2 = await buscarConfiguracao('chave1');
  print('Resultado: $valor2');
}