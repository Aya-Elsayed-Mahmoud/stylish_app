import '../../domain/repository/onboarding_repository.dart';
import '../datasource/onboarding_local_datasource.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource local;

  OnboardingRepositoryImpl(this.local);

  @override
  Future<bool> isCompleted() {
    return local.isCompleted();
  }

  @override
  Future<void> completeOnboarding() {
    return local.completeOnboarding();
  }
}
