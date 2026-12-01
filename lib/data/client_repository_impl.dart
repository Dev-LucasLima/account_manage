import 'package:account_manager/domain/models/client.dart';
import 'package:account_manager/domain/repository/client_repository.dart';
import 'banco_de_dados.dart';

// Quando eu uso o termo 'implements' e na frente o nome da classe, eu sou 
// obrigado a implementar os métodos dessa classe.
// Ex: ClienteRepository tem o método List<Client> buscarTodos();, então eu tenho que implementar esse método.
class ClientRepositoryImpl extends BancoDeDados implements ClientRepository {
  
  // O static faz com que todas as intâncias de ClientRepositoryImpl compartilhem os valores desse mapa.
  // Ou seja, se alguma instância, mudar algum valor, mudou pra todas as instâncias também.
  static Map<int, Client> clientTable = {
    1 : Client(nome: 'Lima Capixaba', descricao: 'Professor de Mobile', idade: 36, id: 1),
    2 : Client(nome: 'Adilson', descricao: 'Cara quieto', idade: 27, id: 2)
  };
  

  // implementação do método do contrato feito com o ClientRepository
  @override
  List<Client> buscarTodos() {
    // acesso todos os valores do mapa e transformo eles em lista
    return clientTable.values.toList();
  }

  
  // implementação do método do contrato feito com o ClientRepository
  // recebo um cliente como parâmetro com os dados que o usuário acabou de passar no sistema.
  @override
  Client criarCliente(Client newClient) {
    // gero um novo id pra salvar na tabela (map interno)
    int novoId = gerarNovoId();

    // crio um novo cliente, mas agora com o novo ID
    Client cliente = Client(
      nome: newClient.getNome, 
      descricao: newClient.getDescricao, 
      idade: newClient.getIdade, 
      id: novoId
    ); 

    // salvo no map
    clientTable[novoId] = cliente;
    
    // devolvo o cliente com os mesmos dados, mas agora com o ID
    return cliente;
  }

  @override
  bool excluirCliente(int id) {
    clientTable.remove(id);
    return true;
  }



}