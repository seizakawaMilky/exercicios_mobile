import 'dart:async';
import 'dart:math';

void main() {
  final eventosController = StreamController<String>();

  int eventosEmitidos = 0;
  Timer.periodic(Duration(milliseconds: 500), (timer) {
    if (eventosEmitidos >= 10) {
      timer.cancel();
      eventosController.close();
      return;
    }

    final eventos = ['clique', 'scroll', 'input'];
    final evento = eventos[Random().nextInt(eventos.length)];
    print('Evento gerado: $evento');
    eventosController.sink.add(evento);

    eventosEmitidos++;
  });

  String? ultimoEvento;
  Timer? debounceTimer;

  eventosController.stream.listen((evento) {
    debounceTimer?.cancel();

    ultimoEvento = evento;
    debounceTimer = Timer(Duration(seconds: 1), () {
      print('Evento processado após debounce: $ultimoEvento');
    });
  });
}