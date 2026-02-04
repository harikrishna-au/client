import '../models/client_model.dart';
import '../mock/mock_clients.dart';

abstract class ClientRepository {
  Future<List<Client>> getClients({String? query});
  Future<void> addClient(Client client);
}

class MockClientRepository implements ClientRepository {
  final List<Client> _clients = [...MockClients.data];

  @override
  Future<List<Client>> getClients({String? query}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (query != null && query.isNotEmpty) {
      return _clients
          .where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    return _clients;
  }

  @override
  Future<void> addClient(Client client) async {
    await Future.delayed(const Duration(milliseconds: 600));
    _clients.add(client);
  }
}
