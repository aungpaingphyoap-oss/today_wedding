import '../datasources/mock_data.dart';
import '../models/service_model.dart';

class ServiceRepository {
  List<ServiceModel> _services = List.from(MockData.services);

  List<ServiceModel> getAllServices() => List.unmodifiable(_services);

  List<ServiceModel> getServicesByCategory(ServiceCategory category) {
    return _services.where((s) => s.category == category).toList();
  }

  ServiceModel? getServiceById(String id) {
    try {
      return _services.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }

  List<ServiceModel> getPopularServices() {
    return _services.where((s) => s.isPopular).toList();
  }

  List<ServiceModel> searchServices(String query) {
    final lowerQuery = query.toLowerCase();
    return _services
        .where(
          (s) =>
              s.name.toLowerCase().contains(lowerQuery) ||
              s.description.toLowerCase().contains(lowerQuery) ||
              s.category.label.toLowerCase().contains(lowerQuery),
        )
        .toList();
  }

  void updateService(ServiceModel updated) {
    final index = _services.indexWhere((s) => s.id == updated.id);
    if (index != -1) {
      _services = List.from(_services)..[index] = updated;
    }
  }

  void addService(ServiceModel service) {
    _services = [..._services, service];
  }

  void deleteService(String id) {
    _services = _services.where((s) => s.id != id).toList();
  }
}
