/* import 'package:appwrite/appwrite.dart';

class AppwriteConfig {
  static const String endpoint = 'https://fra.cloud.appwrite.io/v1';
  static const String projectId = '6b22a858000a441d4573';
}

class AppwriteService {
  static final Client client = Client()
      .setEndpoint(AppwriteConfig.endpoint)
      .setProject(AppwriteConfig.projectId)
      .setSelfSigned(status: false);

  static final Account account = Account(client);
  static final Databases databases = Databases(client);
  static final Storage storage = Storage(client);
} */

import 'package:appwrite/appwrite.dart';

class AppwriteService {
  late final Client client;
  late final Account account;
  late final Databases databases;
  late final Storage storage;

  AppwriteService() {
    client = Client()
      ..setEndpoint('https://fra.cloud.appwrite.io/v1')
      ..setProject('6b22a858000a441d4573')
      ..setSelfSigned(status: false);

    account = Account(client);
    databases = Databases(client);
    storage = Storage(client);
  }
} 





/* import 'package:appwrite/appwrite.dart';

class Appwrite {
  Client client = Client();
  Appwrite() {
    client.setEndpoint('https://cloud.appwrite.io/v1').setProject(
        'flappwrite-tracker'); // For self signed certificates, only use for development
  }
} */
