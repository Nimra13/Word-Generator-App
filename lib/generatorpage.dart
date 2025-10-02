import 'package:flutter/material.dart';
import 'package:myproject_01/model.dart';
import 'package:provider/provider.dart';

class GeneratorPage extends StatelessWidget {
  const GeneratorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WordGeneratorModel>(
      builder:
          (context, model, child) => Scaffold(
            backgroundColor: Colors.orange,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    model.currentWord?.word ?? "no word!",
                    style: TextStyle(fontSize: 30),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          model.addToList();
                          model.toggleLike();
                        },
                        child: Row(
                          children: [
                            model.currentWord?.islike ?? false
                                ? Icon(Icons.favorite)
                                : Icon(Icons.favorite_border_outlined),

                            Text('like'),
                          ],
                        ),
                      ),
                      SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {
                          model.getNext();
                        },
                        child: Text('Next'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
    );
  }
}
