import 'package:account_manager/data/client_repository_impl.dart';
import 'package:account_manager/domain/models/client.dart';
import 'package:account_manager/domain/repository/client_repository.dart';
import 'package:flutter/material.dart';

class ClientController extends ChangeNotifier {
  
  final ClientRepository _repository = ClientRepositoryImpl();

  List<Client> listarClientesSalvos() {
    return _repository.buscarTodos();
  }

  bool excluirClient(int id) {
    _repository.excluirCliente(id);
    notifyListeners();

    return true;
  }

}