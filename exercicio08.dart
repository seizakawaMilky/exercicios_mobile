void main() {
  List<String> frutas = ['maçã', 'banana', 'laranja', 'maracujá', 'limão', 'morango'];
  
  var comM = frutas.where((f) => f.startsWith('m')).toList();
  
  print('Frutas que começam com M:');
  comM.forEach((fruta) => print('$fruta'));
  
  List<String> frutasMaiusculas = frutas.map((fruta) => fruta.toUpperCase())
      .toList();
  
  print('Frutas em maiúsculo:');
  frutasMaiusculas.forEach((fruta) => print('$fruta'));
  }