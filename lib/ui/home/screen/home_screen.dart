import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_testing_practice/ui/favorites/screen/favorites_screen.dart';
import 'package:flutter_testing_practice/ui/home/viewModel/favorites_cubit.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = 'home';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Testing Sample'),
        actions: <Widget>[
          TextButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, FavoritesScreen.routeName);
            },
            icon: const Icon(Icons.favorite_border),
            label: const Text('Favorites'),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: 100,
        cacheExtent: 20.0,
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemBuilder: (context, index) => ItemTile(index),
      ),
    );
  }
}

class ItemTile extends StatelessWidget {
  final int itemNo;

  const ItemTile(this.itemNo, {super.key});

  @override
  Widget build(BuildContext context) {
    var favoritesCubit = FavoritesCubit.get(context);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.primaries[itemNo % Colors.primaries.length],
        ),
        title: Text(
          'Item $itemNo',
          key: Key('text_$itemNo'),
        ),
        trailing: BlocBuilder<FavoritesCubit, FavoritesState>(
          builder: (context, state) {
            return IconButton(
              key: Key('icon_$itemNo'),
              icon: favoritesCubit.favoriteItems.contains(itemNo)
                  ? const Icon(Icons.favorite)
                  : const Icon(Icons.favorite_border),
              onPressed: () {
                !favoritesCubit.favoriteItems.contains(itemNo)
                    ? favoritesCubit.addNewFavorite(itemNo)
                    : favoritesCubit.removeNewFavorite(itemNo);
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
                            Text(favoritesCubit.favoriteItems.contains(itemNo)
                                ? "Added to favorites"
                                : "Removed from favorites",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18
                              ),
                            )
                          ],
                        )
                    )
                );
              },
            );
          },
        ),
      ),
    );
  }
}
