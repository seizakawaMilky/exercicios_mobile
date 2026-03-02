class ContaBancaria {
  String titular;
  double saldo;
  
  ContaBancaria(this.titular, this.saldo);

  void depositar(double valor) {
    saldo += valor;
    print('$saldo');
  }

  void sacar(double valor) {
    saldo -= valor;
    print('$saldo');
  }
}

class ContaPoupanca extends ContaBancaria {
  ContaPoupanca(String titular, double saldo) : super(titular, saldo);
  void aplicarRendimento(double taxa) {
    saldo += saldo * taxa;
    print('$saldo');
  }
}

void main() {
  var conta = ContaBancaria('João', 1000);
  conta.depositar(500);
  conta.sacar(200);

  var poupanca = ContaPoupanca('Maria', 2000);
  poupanca.aplicarRendimento(0.05);
  poupanca.depositar(300);
}