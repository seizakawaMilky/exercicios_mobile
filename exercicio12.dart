class Produto {
    String nome;
    double preco;
    int estoque;
    
    Produto(this.nome, this.preco, this.estoque);
    Produto.semEstoque(this.nome, this.preco) :
      estoque = 0;
  Produto.desconto(this.nome, double precoPadrao, this.estoque) :
    preco = precoPadrao * 0.8;
  
    void exibirInfo() {
      print('Produto: $nome | R\$ $preco | Estoque: $estoque'); } 
}
void main() {
  var p1 = Produto('Caderno', 5.99, 25);
  var p2 = Produto('Lápis', 0.50, 500);
  var p3 = Produto('Borracha', 2.00, 50);
  var p4 = Produto.semEstoque('Mochila', 49.99);
  var p5 = Produto.desconto('Apontador', 2.00, 40);
  
  p1.exibirInfo();
  p2.exibirInfo();
  p3.exibirInfo();
  p4.exibirInfo();
  p5.exibirInfo();
}