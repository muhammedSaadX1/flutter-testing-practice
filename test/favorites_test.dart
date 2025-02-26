import 'package:flutter_testing_practice/ui/home/viewModel/favorites_cubit.dart';
import 'package:test/test.dart';
void main(){
  testFavoritesCubit();
}
testFavoritesCubit(){
  group(
    "test adding favorites",(){
      var cubit = FavoritesCubit();
      
      test("test adding new item", () {
        var number = 35;
        cubit.addNewFavorite(number);
        expect(cubit.favoriteItems.contains(number), true);
      });
      test("test removing item", () {
        var number = 35;
        cubit.removeNewFavorite(number);
        expect(cubit.favoriteItems.contains(number), false);
      });
  }
  );
}