Future<List<String>> buscarProdutos() async {
  await Future.delayed(Duration(seconds: 2));
  return ['Caderno', 'Borracha', 'Lápis'];
}

Future<List<String>> buscarCategorias() async {
  await Future.delayed(Duration(seconds: 1));
  return ['Escolar', 'Escritório'];
}

Future<List<String>> buscarPromocoes() async {
  await Future.delayed(Duration(seconds: 3));
  return ['Caderno - 10% de desconto', 'Lápis - 30% de desconto'];
}

Future<List<String>> buscarDestaques() async {
  await Future.delayed(Duration(seconds: 2));
  return ['Borracha - Leve 3 pague 2', 'Compre 50 reais em cadernos e ganhe um chaveiro'];
}

Future<void> executarSequencial() async {
  final inicio = DateTime.now();

  final produtos = await buscarProdutos();
  final categorias = await buscarCategorias();
  final promocoes = await buscarPromocoes();
  final destaques = await buscarDestaques();

  final fim = DateTime.now();
  final tempoTotal = fim.difference(inicio);

  print(produtos);
  print(categorias);
  print(promocoes);
  print(destaques);
  print('${tempoTotal.inSeconds} segundos para executar');
}

Future<void> executarParalelo() async {
  final inicio = DateTime.now();

  final resultados = await Future.wait([
    buscarProdutos(),
    buscarCategorias(),
    buscarPromocoes(),
    buscarDestaques(),
  ]);

  final fim = DateTime.now();
  final tempoTotal = fim.difference(inicio);

  print(resultados[0]);
  print(resultados[1]);
  print(resultados[2]);
  print(resultados[3]);
  print('${tempoTotal.inSeconds} segundos para executar');
}

Future<void> main() async {
  await executarSequencial();
  await executarParalelo();
}