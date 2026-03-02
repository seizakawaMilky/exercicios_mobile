void main() {
  double calcularArea(double largura, double altura) { return largura * altura; }
  
  double calcularAreaArrow(double l, double h) => l * h;
  
  double area1 = calcularArea(5, 10);
  double area2 = calcularAreaArrow(5, 10);
  
  print('Área usando corpo: $area1');
  print('Área usando arrow function: $area2');
}