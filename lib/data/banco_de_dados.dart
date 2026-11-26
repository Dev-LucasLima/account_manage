class BancoDeDados {
  
  static int _gerenciadorDeId = 0;

  // int gerarNovoId() => ++_gerenciadorDeId;
  int gerarNovoId() {
    _gerenciadorDeId += 1;
    
    return _gerenciadorDeId;
  }

}