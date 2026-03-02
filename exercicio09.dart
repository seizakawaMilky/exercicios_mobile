void pesquisar(Map<int, String> produtos, int id) {
  if (produtos.containsKey(id)) {
    print('Produto encontrado: ID $id - ${produtos[id]}');
  } else {
      print('Produto com ID $id não encontrado.');
    }
  }
  
  void listar(Map<int, String> produtos) {
  print('Lista de produtos:');
  produtos.forEach((id, nome) {
    print('ID $id - $nome');
  });
  }
  
  void remover(Map<int, String> produtos, int id) {
  if (produtos.containsKey(id)) {
    produtos.remove(id);
    print('Produto removido com sucesso.');
  } else {
    print('Produto não encontrado para remoção.');
  }
  }

void main() {
  Map<int, String> produtos = {
    0001: 'Notebook',
    0002: 'Mouse',
    0003: 'Teclado',
    0004: 'Gabinete',
    0005: 'HD Externo',
  };
  
  pesquisar(produtos, 3);
  listar(produtos);
  remover(produtos, 2);
}