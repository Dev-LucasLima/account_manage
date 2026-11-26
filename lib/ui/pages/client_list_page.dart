import 'package:account_manager/domain/models/client.dart';
import 'package:account_manager/ui/controller/client_controller.dart';
import 'package:flutter/material.dart';

class ClientListPage extends StatelessWidget {
  ClientListPage({super.key});

  final ClientController controller = ClientController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lista de cliente')),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, child) {
          List<Client> clientList = controller.listarClientesSalvos();

          return ListView.separated(
            itemBuilder: (context, index) {
              Client client = clientList[index];

              return Text('Nome do cliente: ${client.getNome}');
            },
            separatorBuilder: (context, index) {
              return Divider();
            },
            itemCount: clientList.length,
          );
        },
      ),
    );
  }
}
