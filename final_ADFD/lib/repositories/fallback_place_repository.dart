import '../models/place.dart';
import 'i_place_repository.dart';

/// Decorator combining a primary repository with a fallback repository (OCP, LSP, DIP).
class FallbackPlaceRepository implements IPlaceRepository {
  final IPlaceRepository _primary;
  final IPlaceRepository _fallback;
  final void Function(Object error)? onFallback;

  const FallbackPlaceRepository({
    required IPlaceRepository primary,
    required IPlaceRepository fallback,
    this.onFallback,
  })  : _primary = primary,
        _fallback = fallback;

  @override
  Future<List<Place>> getAllPlace() async {
    try {
      return await _primary.getAllPlace();
    } catch (error) {
      onFallback?.call(error);
      return _fallback.getAllPlace();
    }
  }
}
