void main() {
  String numero = '42';
  int numeroInt = int.parse(numero);
  double numeroDouble = double.parse(numero);
  
  int numero2 = 100;
  String Numero2String = numero2.toString();
  
  print('$numero');
  print('Tipo numero: ${numero.runtimeType}');
  print('Tipo numeroInt: ${numeroInt.runtimeType}');
  print('Tipo numeroDouble: ${numeroDouble.runtimeType}');
  
  print('$numero2');
  print('Tipo numero2: ${numero2.runtimeType}');
  print('Tipo numero2String: ${Numero2String.runtimeType}');
}