import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/service_model.dart';
import 'service_provider.dart';

class PackageBuilderState {
  final Set<String> selectedServiceIds;

  const PackageBuilderState({this.selectedServiceIds = const {}});

  PackageBuilderState copyWith({Set<String>? selectedServiceIds}) {
    return PackageBuilderState(
      selectedServiceIds: selectedServiceIds ?? this.selectedServiceIds,
    );
  }
}

class PackageBuilderNotifier extends StateNotifier<PackageBuilderState> {
  PackageBuilderNotifier() : super(const PackageBuilderState());

  void toggleService(String serviceId) {
    final current = Set<String>.from(state.selectedServiceIds);
    if (current.contains(serviceId)) {
      current.remove(serviceId);
    } else {
      current.add(serviceId);
    }
    state = state.copyWith(selectedServiceIds: current);
  }

  void clearAll() {
    state = const PackageBuilderState();
  }

  void removeService(String serviceId) {
    final current = Set<String>.from(state.selectedServiceIds);
    current.remove(serviceId);
    state = state.copyWith(selectedServiceIds: current);
  }
}

final packageBuilderProvider =
    StateNotifierProvider<PackageBuilderNotifier, PackageBuilderState>((ref) {
  return PackageBuilderNotifier();
});

final selectedServicesProvider = Provider<List<ServiceModel>>((ref) {
  final builderState = ref.watch(packageBuilderProvider);
  final allServices = ref.watch(allServicesProvider);
  return allServices
      .where((s) => builderState.selectedServiceIds.contains(s.id))
      .toList();
});

final packageTotalPriceProvider = Provider<double>((ref) {
  final selected = ref.watch(selectedServicesProvider);
  return selected.fold(0, (sum, s) => sum + s.effectivePrice);
});

final packageItemCountProvider = Provider<int>((ref) {
  return ref.watch(packageBuilderProvider).selectedServiceIds.length;
});
