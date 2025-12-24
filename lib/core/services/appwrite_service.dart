import 'package:appwrite/appwrite.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../config/app_config.dart';

class AppwriteService {
  late final Client client;
  late final Account account;
  late final Databases databases;
  late final Storage storage;
  late final Realtime realtime;

  AppwriteService() {
    client = Client()
        .setEndpoint(AppConfig.appwriteEndpoint)
        .setProject(AppConfig.appwriteProjectId)
        .setSelfSigned(status: true);

    account = Account(client);
    databases = Databases(client);
    storage = Storage(client);
    realtime = Realtime(client);
  }
}

final appwriteServiceProvider = Provider<AppwriteService>((ref) {
  return AppwriteService();
});

final appwriteClientProvider = Provider<Client>((ref) {
  return ref.watch(appwriteServiceProvider).client;
});

final appwriteAccountProvider = Provider<Account>((ref) {
  return ref.watch(appwriteServiceProvider).account;
});

final appwriteDatabasesProvider = Provider<Databases>((ref) {
  return ref.watch(appwriteServiceProvider).databases;
});

final appwriteStorageProvider = Provider<Storage>((ref) {
  return ref.watch(appwriteServiceProvider).storage;
});

final appwriteRealtimeProvider = Provider<Realtime>((ref) {
  return ref.watch(appwriteServiceProvider).realtime;
});
