import 'package:flutter/material.dart';
import 'package:myproject_01/favourites.dart';
import 'package:myproject_01/generatorpage.dart';
import 'package:myproject_01/model.dart';
import 'package:provider/provider.dart';

class MyProject extends StatefulWidget {
  const MyProject({super.key});

  @override
  State<MyProject> createState() => _MyProjectState();
}

class _MyProjectState extends State<MyProject> {
  var selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    Widget page;
    switch (selectedIndex) {
      case 0:
        page = GeneratorPage();
        break;
      case 1:
        page = MyFavouriteList();
        break;
      default:
        throw UnimplementedError('no widget for $selectedIndex');
    }
    return ChangeNotifierProvider(
      create: (context) => WordGeneratorModel(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Scaffold(
            body: Row(
              children: [
                SafeArea(
                  child: NavigationRail(
                    minWidth: 80,
                    labelType: NavigationRailLabelType.all,
                    selectedLabelTextStyle: TextStyle(color: Colors.blueAccent),
                    // extended: true,
                    destinations: [
                      NavigationRailDestination(
                        icon: Icon(Icons.home),
                        label: Text('Home'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.favorite),
                        label: Text('Favourites'),
                      ),
                    ],
                    selectedIndex: selectedIndex,
                    onDestinationSelected: (value) {
                      setState(() {
                        selectedIndex = value;
                      });
                    },
                  ),
                ),
                Expanded(child: Container(child: page)),
              ],
            ),
          );
        },
      ),
    );
  }
}
