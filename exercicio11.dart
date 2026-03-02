class Produto {
    String nome;
    double preco;
    int estoque;
    
    Produto(this.nome, this.preco, this.estoque);
    
    void exibirInfo() {
      print('Produto: $nome | R\$ $preco | Estoque: $estoque'); } }
void main() {
  var p1 = Produto('Caderno', 5.99, 25);
  var p2 = Produto('Lápis', 0.50, 500);
  var p3 = Produto('Borracha', 2.00, 50);
  
  p1.exibirInfo();
  p2.exibirInfo();
  p3.exibirInfo();
}