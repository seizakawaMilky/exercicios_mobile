import 'dart:async';

Future<void> main() async {
  final controller = StreamController<String>();

  controller.stream.listen((mensagem) {
    print('$mensagem');
  });

  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    controller.sink.add('Mensagem $i');
  }

  await controller.close();
}