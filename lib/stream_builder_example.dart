import 'package:flutter/material.dart';

class StreamBuilderExample extends StatefulWidget {
  const StreamBuilderExample({super.key, required this.title});
  final String title;

  @override
  State<StreamBuilderExample> createState() => _StreamBuilderExampleState();
}

class _StreamBuilderExampleState extends State<StreamBuilderExample> {
  Stream<int> countSeconds() async* {
    print("Function starts....");
    while (true) {
      await Future.delayed(Duration(seconds: 2));
      print("Providing Data");
      yield DateTime.now().second;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            StreamBuilder(
              stream: countSeconds(),
              builder: (context, snapshot) {
                print("rebuilding.....");
                if (snapshot.connectionState == ConnectionState.waiting) {
                  print("Waiting.....");
                  return CircularProgressIndicator();
                } else if (snapshot.connectionState == ConnectionState.done ||
                    snapshot.connectionState == ConnectionState.active) {
                  print("Active.....");
                  if (snapshot.hasError) {
                    return Text("Error : ${snapshot.error.toString()}");
                  } else if (snapshot.hasData) {
                    return Text("Seconds : ${snapshot.data.toString()}");
                  } else {
                    return Text("Something Went Wrong");
                  }
                } else {
                  return Text(snapshot.connectionState.toString());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
