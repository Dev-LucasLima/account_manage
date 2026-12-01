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

          return Padding(
            padding: EdgeInsetsGeometry.all(10),
            child: ListView.separated(
              itemBuilder: (context, index) {
                Client client = clientList[index];

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Nome do cliente: ${client.getNome}'),
                    ElevatedButton(
                      onPressed: () => controller.excluirClient(client.id),
                      child: Text('Excluir'),
                    ),
                  ],
                );
              },
              separatorBuilder: (context, index) {
                return Divider();
              },
              itemCount: clientList.length,
            ),
          );
        },
      ),
    );
  }
}
