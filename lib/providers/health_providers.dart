import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_tracker/models/health_models.dart';
import 'package:health_tracker/services/mock_data_service.dart';

final mockDataServiceProvider =
    Provider<MockDataService>((ref) => MockDataService());

final userProvider =
    StateNotifierProvider<UserNotifier, AsyncValue<UserModel>>((ref) {
  return UserNotifier(ref);
});

class UserNotifier extends StateNotifier<AsyncValue<UserModel>> {
  final Ref ref;

  UserNotifier(this.ref) : super(const AsyncValue.loading()) {
    _loadUser();
  }

  Future<void> _loadUser() async {
    try {
      final user = await ref.read(mockDataServiceProvider).getUser();
      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  void updateName(String name) {
    state.whenData((user) {
      final updatedUser = user.copyWith(name: name);
      ref.read(mockDataServiceProvider).updateUser(updatedUser);
      state = AsyncValue.data(updatedUser);
    });
  }

  void updateEmail(String email) {
    state.whenData((user) {
      final updatedUser = user.copyWith(email: email);
      ref.read(mockDataServiceProvider).updateUser(updatedUser);
      state = AsyncValue.data(updatedUser);
    });
  }

  void updateUser(UserModel newUser) {
    ref.read(mockDataServiceProvider).updateUser(newUser);
    state = AsyncValue.data(newUser);
  }
}

final activitiesProvider = FutureProvider<List<ActivityModel>>((ref) async {
  return ref.read(mockDataServiceProvider).getRecentActivities();
});

final heartRateProvider = StreamProvider<HeartRateModel>((ref) async* {
  final service = ref.read(mockDataServiceProvider);
  while (true) {
    yield await service.getHeartRateData();
    await Future.delayed(const Duration(seconds: 5)); // Update every 5 seconds
  }
});

final waterProvider = StateProvider<WaterModel>((ref) {
  return WaterModel(currentIntakeMl: 1200, goalMl: 2500); // Initial mock state
});

final sleepProvider = FutureProvider<SleepModel>((ref) async {
  return ref.read(mockDataServiceProvider).getSleepData();
});
