import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'local_storage.dart';

part 'storage_provider.g.dart';

/// Provides the encrypted [LocalStorage] implementation.
@Riverpod(keepAlive: true)
LocalStorage localStorage(Ref ref) {
  return SecureLocalStorageImpl();
}
