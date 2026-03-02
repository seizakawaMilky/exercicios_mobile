void main() {
  String saudar({required String nome,String titulo = 'Sr.', bool mostrarHora = false,}) {
    String saudacao = 'Bem-vindo, $titulo $nome';
    
    if (mostrarHora) {
    final agora = DateTime.now();
    saudacao += ' - Agora são $agora';
    };
    
    return saudacao;
  };
  
  String pessoa1 = saudar(nome: 'Marcos');
  String pessoa2 = saudar(nome: 'Angela', titulo: 'Sra.');
  String pessoa3 = saudar(nome: 'Joana', titulo: 'Srta.', mostrarHora: true);
  
  print('$pessoa1');
  print('$pessoa2');
  print('$pessoa3');
}