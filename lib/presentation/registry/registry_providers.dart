import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/account.dart';
import '../../domain/models/category.dart';
import '../../domain/models/person.dart';
import '../providers.dart';

final accountsProvider = StreamProvider<List<Account>>(
  (ref) => ref.watch(repositoryProvider).watchAccounts(),
);

final categoriesProvider = StreamProvider<List<Category>>(
  (ref) => ref.watch(repositoryProvider).watchCategories(),
);

final personsProvider = StreamProvider<List<Person>>(
  (ref) => ref.watch(repositoryProvider).watchPersons(),
);
