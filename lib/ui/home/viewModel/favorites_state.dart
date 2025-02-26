part of 'favorites_cubit.dart';

@immutable
sealed class FavoritesState {}

final class FavoritesInitial extends FavoritesState {}
final class FavoritesAddFavorite extends FavoritesState {}
final class FavoritesRemoveFavorite extends FavoritesState {}
