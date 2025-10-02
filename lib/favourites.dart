import 'package:flutter/material.dart';
import 'package:myproject_01/model.dart';
import 'package:provider/provider.dart';

class MyFavouriteList extends StatelessWidget {
  MyFavouriteList({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WordGeneratorModel>(
      builder:
          (context, model, child) => Scaffold(
            backgroundColor: const Color.fromARGB(255, 200, 201, 191),
            body:
                model.favourites.isEmpty
                    ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.emoji_people_outlined, size: 50),
                          Text(
                            'No Fovourite Yet',
                            style: TextStyle(fontSize: 30),
                          ),
                        ],
                      ),
                    )
                    :
                    // ListView(
                    //   children: [
                    //     Text('${model.favourites.length}'),
                    //     for (var pair in model.favourites)
                    //       ListTile(title: Text(pair.asLowerCase)),
                    //   ],
                    // ),
                    ListView.builder(
                      itemCount: model.favourites.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text("${model.favourites[index]}"),
                        );
                      },
                    ),
          ),
    );
  }
}
