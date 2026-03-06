import 'dart:async';

Stream<int> numerosStream() async* {
  for (int i = 1; i <= 20; i++) {
    await Future.delayed(Duration(seconds:1));
    yield i;
  }
}

void main() {
  numerosStream()
      .where((n) => n % 2 == 0)
      .map((n) => n * 2)
      .take(5)
      .listen((n) => print(n));
}