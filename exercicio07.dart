void main() {
  List<int> numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  
  numeros.add(11);
  numeros.remove(5);
  int tamanho = numeros.length;
  int primeiro = numeros.first;
  int ultimo = numeros.last;
  
  print('Lista com $tamanho itens.');
  print('Primeiro item: $primeiro. Último item: $ultimo.');
  numeros.forEach((n) => print('$n'));
  }