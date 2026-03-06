import 'dart:async';

Future<void> main() async {
  final controller = StreamController<int>.broadcast();

  controller.stream.listen((numero) {
    print('Listener 1 - Recebeu: $numero');
  });

  int contador = 0;
  controller.stream.listen((numero) {
    contador++;
    print('Listener 2 - Contador: $contador');
  });

  int soma = 0;
  controller.stream.listen((numero) {
    soma += numero;
    print('Listener 3 - Soma acumulada: $soma');
  });

  for (int i = 1; i <= 10; i++) {
    await Future.delayed(Duration(milliseconds: 500));
    controller.sink.add(i);
  }

  await controller.close();
}