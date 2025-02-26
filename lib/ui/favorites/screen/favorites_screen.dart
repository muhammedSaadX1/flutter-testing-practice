import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_testing_practice/ui/home/viewModel/favorites_cubit.dart';

class FavoritesScreen extends StatelessWidget {
  static const String routeName = "favorite";
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
      ),
      body: BlocBuilder<FavoritesCubit,FavoritesState>(
        builder: (context, state) {
          var cubit = FavoritesCubit.get(context);
          return ListView.builder(
            itemCount: cubit.favoriteItems.length,
            padding: const EdgeInsets.symmetric(vertical: 16),
            itemBuilder: (context, index) => FavoriteItemTile(cubit.favoriteItems[index]),
          );
        },
      ),
    );
  }
}
class FavoriteItemTile extends StatelessWidget {
  const FavoriteItemTile(this.itemNo, {super.key});

  final int itemNo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.primaries[itemNo % Colors.primaries.length],
        ),
        title: Text(
          'Item $itemNo',
          key: Key('favorites_text_$itemNo'),
        ),
        trailing: IconButton(
          key: Key('remove_icon_$itemNo'),
          icon: const Icon(Icons.close),
          onPressed: () {
            FavoritesCubit.get(context).removeNewFavorite(itemNo);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  margin: EdgeInsets.all(8),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)
                  ),
                  backgroundColor: Colors.blue,
                  duration: Duration(seconds: 1),
                  showCloseIcon: true,
                  content: Row(
                    children: [
                      Icon(
                        Icons.favorite,
                        color: Colors.white,
                        size: 40,
                      ),
                      SizedBox(width: 16,),
                      Text("Removed from favorites",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 18
                        ),
                      )
                    ],
                  )
              ),
            );
          },
        ),
      ),
    );
  }
}