import 'package:flutter/material.dart';

class FutureBuilderExample extends StatefulWidget {
  const FutureBuilderExample({super.key, required this.title});
  final String title;

  @override
  State<FutureBuilderExample> createState() => _FutureBuilderExampleState();
}

class _FutureBuilderExampleState extends State<FutureBuilderExample> {
  Future<int> futureFunction() async {
    await Future.delayed(Duration(seconds: 3));
    return 12;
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
            ElevatedButton(
              onPressed: () {
                futureFunction();
                setState(() {});
              },
              child: Text("Click Here!"),
            ),
            FutureBuilder(
              future: futureFunction(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  print("Waiting.....");
                  return CircularProgressIndicator();
                } else if (snapshot.connectionState == ConnectionState.done ||
                    snapshot.connectionState == ConnectionState.active) {
                  print("Active.....");
                  if (snapshot.hasError) {
                    return Text("Error : ${snapshot.error.toString()}");
                  } else if (snapshot.hasData) {
                    return Text("Data : ${snapshot.data.toString()}");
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
