import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProvidersObservers extends ProviderObserver {
  @override
  void didAddProvider(
    ProviderBase<Object?> provider,
    Object? value,
    ProviderContainer container,
  ) {
    // 'Provider ($provider) ${provider.name} was initialized with $value'.log();
  }

  @override
  void didDisposeProvider(
    ProviderBase<Object?> provider,
    ProviderContainer container,
  ) {
    // 'Provider ($provider) ${provider.name} was disposed'.log();
  }

  @override
  void didUpdateProvider(
    ProviderBase<Object?> provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    // 'Provider ($provider) ${provider.name} updated from $previousValue to $newValue'.log();
  }

  @override
  void providerDidFail(
    ProviderBase<Object?> provider,
    Object error,
    StackTrace stackTrace,
    ProviderContainer container,
  ) {
    'Provider ($provider) ${provider.name} threw $error at $stackTrace'.log();
  }
}
