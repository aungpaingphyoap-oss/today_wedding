import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/service_model.dart';
import '../../data/repositories/service_repository.dart';

final serviceRepositoryProvider = Provider<ServiceRepository>((ref) {
  return ServiceRepository();
});

final allServicesProvider = Provider<List<ServiceModel>>((ref) {
  return ref.watch(serviceRepositoryProvider).getAllServices();
});

final popularServicesProvider = Provider<List<ServiceModel>>((ref) {
  return ref.watch(serviceRepositoryProvider).getPopularServices();
});

final servicesByCategoryProvider =
    Provider.family<List<ServiceModel>, ServiceCategory>((ref, category) {
  return ref.watch(serviceRepositoryProvider).getServicesByCategory(category);
});

final serviceByIdProvider =
    Provider.family<ServiceModel?, String>((ref, id) {
  return ref.watch(serviceRepositoryProvider).getServiceById(id);
});

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultsProvider = Provider<List<ServiceModel>>((ref) {
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) return ref.watch(allServicesProvider);
  return ref.watch(serviceRepositoryProvider).searchServices(query);
});

final selectedCategoryProvider = StateProvider<ServiceCategory?>((ref) => null);

final filteredServicesProvider = Provider<List<ServiceModel>>((ref) {
  final category = ref.watch(selectedCategoryProvider);
  final query = ref.watch(searchQueryProvider);
  final repo = ref.watch(serviceRepositoryProvider);

  List<ServiceModel> results;
  if (query.isNotEmpty) {
    results = repo.searchServices(query);
  } else if (category != null) {
    results = repo.getServicesByCategory(category);
  } else {
    results = repo.getAllServices();
  }
  return results;
});
