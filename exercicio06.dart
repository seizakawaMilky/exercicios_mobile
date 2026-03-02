double executarOperacao(double a, double b, Function operacao) {
  return operacao(a, b);
}

void main() {
  double soma(double x, double y) {
    return x + y;
  }
  
  double diferenca(double x, double y) {
    return x - y;
  }
  
  double mult(double x, double y) {
    return x * y;
  }
  
  double divisao(double x, double y) {
    return x / y;
  }
  
   print("Soma: ${executarOperacao(10, 5, soma)}");
  print("Subtração: ${executarOperacao(10, 5, diferenca)}");
  print("Produto: ${executarOperacao(10, 5, mult)}");
  print("Divisão: ${executarOperacao(10, 5, divisao)}");
}