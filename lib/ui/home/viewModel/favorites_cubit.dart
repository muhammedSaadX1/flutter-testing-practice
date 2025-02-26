import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(FavoritesInitial());
  static FavoritesCubit get(context)=>BlocProvider.of(context);

  List<int> favoriteItems = [];

  addNewFavorite(int item){
    favoriteItems.add(item);
    emit(FavoritesAddFavorite());
  }
  removeNewFavorite(int item){
    favoriteItems.remove(item);
    emit(FavoritesRemoveFavorite());
  }
}
