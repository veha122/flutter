import 'package:e_learning/base/BaseState.dart';
import 'package:e_learning/model/Favorite.dart';

class FavoriteState extends BaseState {
  final List<Favorite> favorites;
  FavoriteState({this.favorites = const [], super.isLoading, super.error});
  FavoriteState copyWith({
    List<Favorite>? favorites,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return FavoriteState(
      favorites: favorites ?? this.favorites,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : error ?? this.error,
    );
  }
}
