abstract class Veiculo {
  void acelerar();
}

class Carro extends Veiculo {
  @override
  void acelerar() {
    print("Carro está acelerando");
  }
}

class Moto extends Veiculo {
  @override
  void acelerar() {
    print("Moto está acelerando");
  }
}

void main() {
  List<Veiculo> veiculos = [
    Carro(),
    Moto(),
  ];

  for (var veiculo in veiculos) {
    veiculo.acelerar();
  }
}