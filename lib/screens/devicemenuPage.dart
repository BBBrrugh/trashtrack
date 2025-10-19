import 'package:flutter/material.dart';
import 'package:trashtrack/widgets/googleMaps.dart';
import 'package:trashtrack/widgets/progressWidget.dart';

class deviceMenu extends StatelessWidget {
  const deviceMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('TrashTrack'),
          backgroundColor: Colors.green,
        ),
        body: Column(
          // mainAxisAlignment: MainAxisAlignment,
          children: [
            Container(
              margin: EdgeInsets.only(left: 20, top: 20),
              height: 210,
              width: 230,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                // color: Colors.pinkAccent,
              ),
              child: Flexible(child: DeterminateCircularProgress()),
            ),
            Divider(
              indent: 20,
              endIndent: 20,
            ),
            Padding(
              padding: EdgeInsets.all(20),
              // decoration: BoxDecoration(border: ),
              child: Row(
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  Expanded(
                    child: Container(
                      color: Colors.blueAccent,
                      height: 50,
                      width: 30,
                      child: Text('Device id'),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      color: Colors.greenAccent,
                      height: 50,
                      width: 30,
                      child: Text('device owner'),
                    ),
                  ),
                  // Padding(
                  //   padding: const EdgeInsets.all(8.0),
                  //   child: BisligMapWidget(),
                  // )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
